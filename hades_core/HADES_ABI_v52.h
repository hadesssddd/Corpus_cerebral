#ifndef HADES_ABI_V52_H
#define HADES_ABI_V52_H

#include <stddef.h>
#include <stdint.h>

#define HADES_ABI_V52        0x00050200U
#define HADES_SIGNATURE      0x48414445535F564FULL
#define HADES_MAX_OPCODE     4096U
#define HADES_REPLAY_SLOTS   1024U
#define HADES_MAX_PAYLOAD    16U

typedef struct {
    uint64_t signature;
    uint32_t opcode;
    uint32_t length;
    uint32_t flags;
    uint32_t version;
    uint64_t timestamp;
    uint64_t nonce;
    uint8_t  payload[16];
    uint8_t  hmac[16];
} JetPacketV52;

_Static_assert(sizeof(JetPacketV52) == 72, "JetPacketV52 debe ser 72 bytes");
_Static_assert(offsetof(JetPacketV52, hmac) == 56, "hmac offset debe ser 56");

#define OP_XOR    0x110U
#define OP_SWAP   0x220U
#define OP_CHK    0x330U
#define OP_NOP    0x440U
#define OP_CMP    0x550U
#define OP_PING   0x880U
#define OP_TIME   0xBB0U
#define OP_COMP   0xE10U
#define OP_DECOMP 0xE20U

uint32_t hades_version_v52(void);
int hades_init_v52(const char *hex_key);
int hades_sign_v52(JetPacketV52 *pkt);
int dispatch_packet_v52(JetPacketV52 *in, JetPacketV52 *out);

#endif
