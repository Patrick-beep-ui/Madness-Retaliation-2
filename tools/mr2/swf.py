"""Bounded SWF container and ABC constant-pool readers; never execute the SWF."""
from dataclasses import dataclass
import hashlib
import math
import struct
import zlib

MAX_SWF_BYTES = 32 * 1024 * 1024


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def u30(n):
    if not 0 <= n < (1 << 30):
        raise ValueError('Value outside U30 range')
    out = bytearray()
    while n >= 128:
        out.append((n & 127) | 128)
        n >>= 7
    return bytes(out + bytes([n]))


def read_u(data, pos):
    value = 0
    start = pos
    for shift in range(0, 35, 7):
        if pos >= len(data):
            raise ValueError('Truncated variable-length integer')
        b = data[pos]
        pos += 1
        value |= (b & 127) << shift
        if not b & 128:
            if value >= (1 << 32):
                raise ValueError('Invalid variable-length integer')
            return value, pos
    raise ValueError(f'Unterminated integer at {start}')


@dataclass
class Tag:
    code: int
    payload: bytes
    long_header: bool


@dataclass
class Swf:
    signature: bytes
    version: int
    movie_header: bytes
    tags: list

    @classmethod
    def read(cls, raw):
        if len(raw) < 12 or raw[:3] not in (b'CWS', b'FWS'):
            raise ValueError('Expected a CWS/FWS file')
        declared = struct.unpack_from('<I', raw, 4)[0]
        if not 12 <= declared <= MAX_SWF_BYTES:
            raise ValueError('Invalid or excessive SWF size')
        if raw[:3] == b'CWS':
            inflater = zlib.decompressobj()
            body = inflater.decompress(raw[8:], declared - 8 + 1)
            if not inflater.eof or inflater.unused_data or len(body) != declared - 8:
                raise ValueError('Truncated, trailing, or oversized compressed SWF')
        else:
            body = raw[8:]
        if len(body) != declared - 8:
            raise ValueError('SWF length mismatch')
        nbits = body[0] >> 3
        movie_end = (5 + 4 * nbits + 7) // 8 + 4
        if movie_end > len(body):
            raise ValueError('Truncated movie header')
        tags = []
        pos = movie_end
        while pos + 2 <= len(body):
            header = struct.unpack_from('<H', body, pos)[0]
            pos += 2
            code, length = header >> 6, header & 63
            is_long = length == 63
            if is_long:
                if pos + 4 > len(body):
                    raise ValueError('Truncated tag length')
                length = struct.unpack_from('<I', body, pos)[0]
                pos += 4
            if pos + length > len(body):
                raise ValueError('Truncated tag payload')
            tags.append(Tag(code, body[pos:pos + length], is_long))
            pos += length
            if code == 0:
                if length or pos != len(body):
                    raise ValueError('Invalid End tag')
                break
        if not tags or tags[-1].code != 0:
            raise ValueError('Missing End tag')
        return cls(raw[:3], raw[3], body[:movie_end], tags)

    def write(self):
        body = bytearray(self.movie_header)
        for tag in self.tags:
            long_header = tag.long_header or len(tag.payload) >= 63
            body += struct.pack('<H', (tag.code << 6) | (63 if long_header else len(tag.payload)))
            if long_header:
                body += struct.pack('<I', len(tag.payload))
            body += tag.payload
        header = self.signature + bytes([self.version]) + struct.pack('<I', len(body) + 8)
        return header + (zlib.compress(bytes(body), 9) if self.signature == b'CWS' else bytes(body))

    def abc(self):
        indices = [i for i, tag in enumerate(self.tags) if tag.code == 82]
        if len(indices) != 1:
            raise ValueError('This build requires exactly one DoABC tag')
        index = indices[0]
        payload = self.tags[index].payload
        end = payload.find(b'\0', 4)
        if end < 0:
            raise ValueError('Invalid DoABC name')
        return index, end + 1, payload[end + 1:]


class Pool:
    """Preserve integer pools verbatim; grow doubles/UTF-8 strings without reindexing."""
    def __init__(self, abc):
        self.abc = abc
        pos = 4  # minor and major ABC versions
        self.integer_start = pos
        for _ in range(2):
            count, pos = read_u(abc, pos)
            for _ in range(max(0, count - 1)):
                _, pos = read_u(abc, pos)
        self.double_start = pos
        count, pos = read_u(abc, pos)
        self.doubles = [float('nan')]
        for _ in range(max(0, count - 1)):
            if pos + 8 > len(abc):
                raise ValueError('Truncated double pool')
            self.doubles.append(struct.unpack_from('<d', abc, pos)[0])
            pos += 8
        self.string_start = pos
        count, pos = read_u(abc, pos)
        self.strings = ['']
        self.string_ranges = []
        for _ in range(max(0, count - 1)):
            start = pos
            length, pos = read_u(abc, pos)
            if pos + length > len(abc):
                raise ValueError('Truncated string pool')
            self.strings.append(abc[pos:pos + length].decode('utf-8'))
            self.string_ranges.append((start, pos + length))
            pos += length
        self.end = pos
        self.original_doubles = len(self.doubles)
        self.original_strings = len(self.strings)

    def string(self, value):
        if value in self.strings:
            return self.strings.index(value)
        self.strings.append(value)
        return len(self.strings) - 1

    def double(self, value):
        if not math.isfinite(value):
            raise ValueError('Non-finite literal')
        if value in self.doubles:
            return self.doubles.index(value)
        self.doubles.append(value)
        return len(self.doubles) - 1

    def encoded(self):
        integer_bytes = self.abc[self.integer_start:self.double_start]
        doubles = u30(len(self.doubles)) + b''.join(struct.pack('<d', n) for n in self.doubles[1:])
        strings = bytearray(u30(len(self.strings)))
        for value in self.strings[1:]:
            encoded = value.encode('utf-8')
            strings += u30(len(encoded)) + encoded
        return integer_bytes + doubles + bytes(strings)


def apply_edits(data, edits):
    """Offsets refer to the pinned input, so edits cannot silently shift later targets."""
    pos = 0
    out = bytearray()
    for start, end, replacement in sorted(edits):
        if start < pos or end < start or end > len(data):
            raise ValueError('Overlapping or out-of-range edit')
        out += data[pos:start]
        out += replacement
        pos = end
    out += data[pos:]
    return bytes(out)
