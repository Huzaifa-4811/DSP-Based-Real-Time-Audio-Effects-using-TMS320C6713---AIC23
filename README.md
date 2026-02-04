# Real-Time Audio Effects using TMS320C6713

This project implements a **Real-Time Audio Effects and Voice Processing System**
using the **TMS320C6713 DSP Starter Kit** and the **TLV320AIC23 Audio Codec**.

The system processes live audio input and applies different voice effects in
real time using circular buffering and sample-level DSP techniques.

---

## 🎯 Features

The following **four real-time voice effects** are implemented and tested on
the DSP kit:

### 1. High Pitch Effect
- Increases the pitch of the input voice
- Achieved by **reading samples at 2× speed** from a circular buffer
- Produces a “chipmunk” style voice

### 2. Low Pitch Effect
- Decreases the pitch of the input voice
- Implemented by **reading samples at 0.5× speed**
- Produces a deep, slowed-down voice

### 3. Robotic Voice Effect
- Creates a robotic sound texture
- Implemented using **periodic signal inversion**
- Adjustable robotic intensity using a control parameter

### 4. Echo Effect
- Adds delayed repetitions of the input voice
- Implemented using a **circular delay buffer with feedback**
- Configurable delay, wet gain, and feedback level

---

## 🧱 System Block Diagram

**Signal Flow:**

Microphone / Line Input
↓
AIC23 Codec (ADC)
↓
TMS320C6713 DSP
(High Pitch | Low Pitch | Robotic | Echo)
↓
AIC23 Codec (DAC)
↓
Speaker / Headphones


---

## 🛠️ Hardware Used

- TMS320C6713 DSP Starter Kit (DSK)
- Microphone or Line-In audio source(mobile phone or laptop input using aux cable is prefered)
- Speaker / Headphones

---

## 💻 Software Used

- Code Composer Studio (CCS)
- TI DSP/BIOS libraries
- DSK6713 Board Support Libraries
- Embedded C language

---

## 🚀 How to Run

1. Open **Code Composer Studio**
2. Create a new C project for **TMS320C6713**
3. Add the required DSP libraries
4. Copy one effect source file at a time:
   - `high_pitch.c`
   - `low_pitch.c`
   - `robotic.c`
   - `echo.c`
5. Build and load the program to the DSP
6. Connect audio input and observe real-time output

> ⚠️ Only one effect should be loaded at a time unless a menu-based selection is implemented.

---


---

## 📌 Notes

- Sampling Frequency: **16 kHz**
- Audio is processed in **real time**
- All effects are implemented using **time-domain DSP techniques**
- Floating-point operations are supported by the C6713 architecture

---

## 👨‍💻 Author

**Huzaifa Shabbir**
mail: huzaifa.34@iiee.edu.pk 
 


