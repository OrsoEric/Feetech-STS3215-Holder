# Documentation

[Feetech STS Series](https://www.feetechrc.com/sts_ttl_series%20servo)

[Tutorial](https://www.hackster.io/ian-hong/feetech-serial-bus-servo-sts3215-setup-guide-fd16aa)

![](/images/STS3212%20Drawing.jpg)

# BOM

[STS3215 C001 7.4V](https://www.feetechrc.com/74v-19-kgcm-plastic-case-metal-tooth-magnetic-code-double-axis-ttl-series-steering-gear)

[STS3215 C018 12V](https://www.feetechrc.com/525603)

[M3 D8 H4 Bearing](https://www.ebay.it/itm/126201945413)

M3x16 round head for the bearing


# Add the front rails

Now I'm adding the rails in front of the screws. 

![](/images/Screenshot%202026-12-08%20100944.jpg)

I need to modify the geometry, the case I need to do with it's own difference so I can add geometry to it

![](/images/Screenshot%202026-12-08%20102408.jpg)

Front rail and screw complete

I tested the margin and wall thickness and seems to check out

# Add the rear rails

It's horizontal to fit

![](/images/Screenshot%202026-12-08%20113825.jpg)

# Assembly

The H rails won't let the servo in, this has to change.

I'm thinking of splitting the case in two vertically, and sandwitch it

Another idea is to change the construction with the rear plate lid and screw and bolt
    seems like the better idea
    it scales to twinned container for the scope of pupper shoulder

This looks workable for now, but I feel I can do better buryint the nuts in the side wall

![](/images/Screenshot%202026-12-08%20123730.jpg)

# Prototype

Added a function to split in halves. I can do better by adding alignment features?

I think I should use the case as primitive and add the flanges in another module

I can do better on the bolt, I don't think I need a guard for the bolt?

Before progressing I print a prototype, added a cute explode parameter

![](/images/Screenshot%202026-12-08%20125645.jpg)

Slicing

![](/images/Screenshot%202026-12-08%20130651.jpg)

# Refit

The floating shaft didn't fit, I made an hole for it, reprinted and now fits great

![](images/ensh-ot-%202_26_-1_Screenshot%202026-12-08%20181211.jpg)

![](/images/2026-12-08_17_49_IMG_20261208_174951.jpg)

# Twin Servo

Added Hub and peg and twinned the motors

![](/images/Screenshot%202026-12-12%20120737.jpg)

![](/images/2026-12-12_14_04_IMG_20261212_140427.jpg)

The holes are too small for the screwdriver

I'm thinking of adding 


# Bearings

I need to fix the passive anchor point, the hub isn't good enough.

## Axial Bearing

This isn't very good it takes too much space

![](/images/2026-12-13_11_22_IMG_20261213_112207.jpg)

## Radial Bearing

This seems the right solution, I use 3x8x4 bearing screwed to the holder and plugs in the structure

![](/images/2026-12-12_17_52_IMG_20261212_175259.jpg)

## 3° Print 

This is getting close to working. 

I need just to move the flanges all top side

![](/images/2026-12-13_16_50_IMG_20261213_165005.jpg)

![](/images/2026-12-13_16_52_IMG_20261213_165220.jpg)

Printed with variable layer height

![](/images/Screenshot%202026-12-13%20142629.png)

# Attribution

### Reference model

https://www.printables.com/model/1477431-servo-motor-sts3215-feetech-model/files