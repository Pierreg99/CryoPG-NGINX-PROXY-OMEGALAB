import asyncio
import grpc
from websockets.asyncio.client import connect

async def ws():
    async with connect("ws://proxy:8080/ws", open_timeout=5) as conn:
        await conn.send("omega-echo")
        assert await asyncio.wait_for(conn.recv(), 5) == "omega-echo"
asyncio.run(ws())
with grpc.insecure_channel("proxy:8082") as channel:
    ping = channel.unary_unary("/omega.Echo/Ping")
    assert ping(b"", timeout=5) == b""
print("WebSocket and gRPC verified")
