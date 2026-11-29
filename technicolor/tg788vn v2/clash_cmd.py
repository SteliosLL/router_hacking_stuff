import sys
import paramiko

HOST = "192.168.1.254"
USER = "TELMEX"
PASS = "2400B27AA4"


def run_clash(commands):
    client = paramiko.SSHClient()
    client.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    client.connect(
        HOST,
        username=USER,
        password=PASS,
        timeout=10,
        allow_agent=False,
        look_for_keys=False,
    )
    for cmd in commands:
        print(f"=== {cmd} ===")
        _, out, err = client.exec_command(cmd)
        print(out.read().decode(errors="replace"))
        e = err.read().decode(errors="replace")
        if e:
            print("STDERR:", e)
    client.close()


if __name__ == "__main__":
    run_clash(sys.argv[1:])
