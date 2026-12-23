# FAQ

## Why are contributions not accepted?

Dayshade is a working example, published so people can learn from it. Changes come only from Steff's own [backlog](../BACKLOG.md), so pull requests are closed without review. You may fork it, copy parts and adapt them under the licences, without the CoachSteff brand ([brand notes](../TRADEMARKS.md)). Bug reports and ideas are welcome: [report a bug](https://github.com/CoachSteff/feedback/issues/new?template=bug-report-dayshade.yml) or [suggest an idea](https://github.com/CoachSteff/feedback/issues/new?template=idea-dayshade.yml).

## What does it cost in CPU and battery?

It used about 5% of one CPU core in a measurement of version 1.11.0. That was on a Mac with an M2 Max chip and two displays, at the default 30 frames per second. It is the average over two minutes, for the Dayshade process alone. The method is in the [backlog](../BACKLOG.md), item B-058. The extra work it gives the macOS window server was not measured. Battery life has not been measured, so there is no figure for it.

To use less, choose a lower frame rate or pause the animation ([settings](settings.md#animation)).

## What does it send over the network?

On a fresh install, nothing by itself. There is no telemetry. [Privacy](privacy.md#what-goes-over-the-network) lists each case in which it uses the network.

## How was it built?

Steff built it with AI coding agents, working from a written backlog. The full story is in [How it was built](https://dayshade.coachsteff.live/#how-it-was-built).
