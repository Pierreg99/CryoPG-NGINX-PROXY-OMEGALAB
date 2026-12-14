"""Local echo services, no public listener or user data storage."""
import asyncio
from concurrent.futures import ThreadPoolExecutor
import grpc
from websockets.asyncio.server import serve

async def echo(ws):
    async for message in ws:
        await ws.send(message)

def ping(payload, context):
    if payload != b"":
        context.abort(grpc.StatusCode.INVALID_ARGUMENT, "expected Empty")
    return b""

async def main():
    server = grpc.server(ThreadPoolExecutor(max_workers=4), options=[("grpc.max_receive_message_length", 1024)])
    server.add_generic_rpc_handlers((grpc.method_handlers_generic_handler("omega.Echo", {"Ping": grpc.unary_unary_rpc_method_handler(ping)}),))
    server.add_insecure_port("0.0.0.0:50051")
    server.start()
    try:
        async with serve(echo, "0.0.0.0", 8765, max_size=1024, max_queue=8):
            await asyncio.Future()
    finally:
        server.stop(2)
if __name__ == "__main__":
    asyncio.run(main())
