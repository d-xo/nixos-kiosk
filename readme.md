# Nixos Kiosk

Testing:

```
nix build .#nixosConfigurations.kiosk.config.system.build.isoImage && qemu-system-x86_64 -enable-kvm -m 256 -cdrom result/iso/*.iso
```
