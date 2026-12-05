# Weekend-O-Meter for KDE Plasma 6

![Weekend-O-Meter filling up](beer-filling.png)

A beer glass in your panel that fills up Monday to Friday and drains over the weekend.

## Install

### From Plasma (easiest)
Right-click your panel → **Add Widgets…** → **Get New Widgets** → **Download New Plasma Widgets**, search for **Weekend-O-Meter** and click **Install**.

### From the KDE Store
Download the `.plasmoid` file from the [KDE Store](https://store.kde.org/p/2383551), then run:

```bash
kpackagetool6 -t Plasma/Applet -i weekend-o-meter.plasmoid
```

### From source
```bash
git clone https://github.com/rkomoran/weekend-o-meter.git
cd weekend-o-meter
kpackagetool6 -t Plasma/Applet -i .
```

Then right-click your panel → **Add Widgets…** → search "Weekend" and drag it onto your panel.

## Credits
Based on [Weekend-O-Meter](https://github.com/coffeverton/weekend-o-meter) by coffeverton (icons and idea).
Licensed under GPL-2.0-or-later.
