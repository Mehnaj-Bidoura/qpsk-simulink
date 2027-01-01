# QPSK Transmitter and Receiver in MATLAB Simulink

A Simulink model of a complete QPSK link: two random bit streams are modulated, sent through a noisy (AWGN) channel, demodulated and compared with the original bits. The bit error rate (BER) is measured at five noise levels and compared with theory.

Group project for EEE341L (Introduction to Communication Engineering Laboratory), BRAC University, Fall 2026.

![BER curve](results/BER_curve.png)

## Results

| Eb/N0 (dB) | Noise variance | Bit errors | Total bits | Measured BER | Theoretical BER |
| --- | --- | --- | --- | --- | --- |
| 0 | 2048.00 | 750 | 10,000 | 0.0750 | 0.0786 |
| 2 | 1292.20 | 346 | 10,000 | 0.0346 | 0.0375 |
| 4 | 815.32 | 148 | 12,000 | 0.0123 | 0.0125 |
| 6 | 514.43 | 166 | 62,808 | 0.00264 | 0.00239 |
| 8 | 324.59 | 72 | 400,000 | 0.00018 | 0.00019 |

`results/BER_results.csv` also has the 1, 3, 5 and 7 dB runs.

## How it works

**Transmitter.** Two Bernoulli generators each produce 1 bit/s. Each bit is mapped to -1 or +1, scaled by 4 and multiplied by a 30 Hz carrier. The Q and I carriers are 90° apart. Their sum is the QPSK signal: its amplitude stays the same and the data is in the phase.

![Transmitter block diagram](results/block_diagram_TX.png)

At 3 s both bits change, so the phase jumps by 180°:

![Phase change at 3 s](results/tx_phase_change.png)

**Channel.** A Random Number block adds zero-mean Gaussian noise at the signal's sample time (1/256 s).

**Receiver.** Each branch multiplies the received signal by its matching carrier, integrates over one bit (256 samples) and decides 1 if the result is above zero. Error Rate Calculation blocks compare the decisions with the transmitted bits, using a receive delay of 1 bit.

![Receiver block diagram](results/block_diagram_RX.png)

![Q branch waveforms in the receiver](results/rx_q_waveforms.png)

## Run it

Built in MATLAB R2024a. Needs Simulink and Communications Toolbox.

1. Open `QPSK_Complete.slx` and run it. The saved settings (10 s, noise variance 1) show the waveforms.
2. To measure a BER point, set the variance of the Random Number block inside `QPSK_TX` to a value from the table.
3. Set the stop time: 5,000 s for 0 and 2 dB, 6,000 s for 4 dB, 31,404 s for 6 dB and 200,000 s for 8 dB. Errors are rarer at high Eb/N0, so those runs need more bits.
4. Run it. The BER is saved to the workspace.
5. Run `plot_BER.m` to draw the BER curve from the measured values.

The variance comes from Eb = 4² × 256 = 4096 and variance = Eb / (2 × 10^(dB/10)).

## Limits

The receiver uses the same carrier frequency and phase as the transmitter, so the results are for a perfectly synchronized link. Phase and timing errors were not tested.
