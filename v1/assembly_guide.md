# Mino v1 assembly guide

Prototype build order. Work on a bench with the bot on stands; wheels off the
ground until the drive test. Follow each component maker's instructions for
torque, wiring, and battery handling — this guide sequences the work, it does
not replace those manuals.

## Tools
Hex keys / sockets (M5, M6), rivet gun, drill + step bit, crimper, multimeter,
torque wrench, foam knife, silicone sealant, cable ties, stands, scale.

## 1. Chassis and drive
1. Lay the 640×460×40 chassis plate flat; mark wheelbase 460 and track y=±225.
2. Bolt the two axle/motor mount bars across the plate (M6, threadlocker).
3. Fit hub-motor wheels Ø220×70; route motor cables inward with drip loops.
4. Fit front/rear bumpers. Spin each wheel by hand: no rub, no wobble.
5. Stand the chassis at 90 mm clearance and confirm it sits level.

## 2. Battery and power (certified pack only)
1. Bolt slide rails + tray (420×300×90) to the chassis, z 130–220.
2. Slide in the certified 48 V pack; fit retention strap. It must not move
   when the chassis is tilted 20° each way.
3. Wire: pack → main fuse → e-stop → controllers/compute. No unfused leads.
4. Multimeter check polarity and voltage before connecting controllers.

## 3. Body shell and cargo bay
1. Rivet/bolt tapered shell panels (660×480 base → 600×440 top, z 130–560).
2. Seal panel seams; leave the cargo opening (400×340) clear.
3. Fit insulation + food-safe liner; floor at z=220.
4. Fit bowl cradle ring (Ø190) and drink tray; drop in the sealed-bag insert
   (360×300×260). It should lift out by its handles without snagging.
5. Water test: sealed bowl of water in cradle, tilt bot 8° each way — no spill,
   no insert movement. Fix before going further.

## 4. Lid
1. Fit silicone gasket to the lid underside (620×460×55 lid).
2. Bolt rear hinge; check lid opens past vertical and stays, closes flush.
3. Fit front latch + lock + lid-open/tamper switch; wire switch to compute.
4. Hose test (gentle shower, lid closed): cargo bay stays dry.

## 5. Sensor mast and electronics
1. Bolt mast at x=+240; head 140×92×70, lidar puck on top (top ≈780).
2. Fit front camera pair in head, rear camera, 6 ultrasonic/ToF rangers,
   IMU flat on chassis centreline, GNSS antenna on lid with sky view.
3. Mount compute + controllers with airflow; label every cable both ends.
4. Fit light bars, buzzer, e-stop where a bystander can reach it.

## 6. Bring-up (in this order, wheels on stands)
1. Power on compute only: sensors enumerate, lid switch reads, e-stop reads.
2. Calibrate IMU level; check lidar 360° view is unobstructed by the mast.
3. Enable controllers at low current limit: each wheel turns the commanded
   direction; e-stop halts all four instantly. Repeat 5 times.
4. Lower to ground. Drive a taped 5 m square at ≤2 km/h, spotter with e-stop
   access. Then ramps, then a 40 mm step, then (only then) payload.

## 7. Payload and thermal test
1. Load 12 kg (water containers first, real pho last). Re-check braking distance.
2. Hot-water bowl, sealed bag, lid locked: log temperature at 0/15/30 min.
3. Confirm the customer flow: lid unlocks only on correct code/app action,
   tamper switch logs any earlier opening, seal bar is visibly intact.

## Maintenance rhythm
Daily: tire/wheel check, gasket wipe, insert wash, battery swap/inspect.
Weekly: fastener torque spot-check, cable chafe check, sensor window clean.
After any impact: stands test (step 6.3) before returning to service.
