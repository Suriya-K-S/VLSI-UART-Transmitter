# UART Transmitter Using Verilog HDL

## Project Overview

This project implements a UART (Universal Asynchronous Receiver Transmitter) Transmitter using Verilog HDL.

The transmitter sends 8-bit data serially with a Start Bit and Stop Bit.

## UART Frame Format

Start Bit | Data[7:0] | Stop Bit

0 | 8-bit Data | 1

## Features

* 8-bit Data Transmission
* Start Bit Generation
* Stop Bit Generation
* Serial Data Output
* Transmission Complete Signal

## Inputs

| Signal       | Description        |
| ------------ | ------------------ |
| clk          | Clock              |
| rst          | Reset              |
| start        | Start Transmission |
| data_in[7:0] | Input Data         |

## Outputs

| Signal | Description           |
| ------ | --------------------- |
| tx     | Serial Output         |
| done   | Transmission Complete |

## Concepts Used

* Shift Register
* Sequential Logic
* Serial Communication
* UART Protocol

## Tools Used

* Verilog HDL
* Icarus Verilog
* VS Code
* GitHub

## Project Structure

RTL/
└── uart_tx.v

TB/
└── uart_tx_tb.v

## Author

Suriya K S

Electronics and Communication Engineering

Government College of Engineering, Erode

