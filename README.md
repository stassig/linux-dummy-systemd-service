# Dummy systemd Service

A basic systemd service that runs continuously and writes a log message every 10 seconds.

## Files

- `dummy.sh`: Runs the background script.
- `dummy.service`: Configures the systemd service.

## Setup

### 1. Install the script

```bash
sudo cp dummy.sh /usr/local/bin/dummy.sh
```

### 2. Install the service file

```bash
sudo cp dummy.service /etc/systemd/system/dummy.service
```

### 3. Reload systemd

```bash
sudo systemctl daemon-reload
```

### 4. Enable and start the service

```bash
sudo systemctl enable --now dummy
```

## Logs

Follow systemd journal:

```bash
sudo journalctl -u dummy -f
```

Follow the log file:

```bash
sudo tail -f /var/log/dummy-service.log
```

## Remove the Service

```bash
sudo systemctl disable --now dummy
sudo rm /etc/systemd/system/dummy.service
sudo rm /usr/local/bin/dummy.sh
sudo rm /var/log/dummy-service.log
sudo systemctl daemon-reload
```

---

Based on the [Dummy Systemd Service assignment](https://roadmap.sh/projects/dummy-systemd-service) from [roadmap.sh](https://roadmap.sh/).
