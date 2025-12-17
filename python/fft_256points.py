#!/usr/bin/env python3
# -*- coding: utf-8 -*-

# TODO: format the code

import numpy as np
from cordic_magnitude import cordic_magnitude_fixed_q5_10

def rearrange_fft_input(inputDataRe, inputDataImag, inputNum):
    rearrangeRe = np.zeros(inputNum)
    rearrangeImag = np.zeros(inputNum)
    power = int(np.log2(inputNum))

    for i in range(inputNum):
        iori = i
        idx = 0
        shifts = power - 2
        while shifts >= 0:
            idx += (iori % 4) << shifts
            shifts -= 2
            iori >>= 2

        rearrangeRe[idx] = inputDataRe[i]
        rearrangeImag[idx] = inputDataImag[i]
    # print(rearrangeRe)
    # print(rearrangeImag)

    return rearrangeRe, rearrangeImag

# implement the basic radix4 fft first
def FFT_radix4(inputDataRe, inputDataImag, inputNum):
    # reverse the input "AA BB CC DD" -> "DD CC BB AA"
    inputDataRe, inputDataImag = rearrange_fft_input(inputDataRe, inputDataImag, inputNum)

    power4 = int(np.log2(inputNum) // 2)

    for stage in range(power4):     # 0, 1, 2...
        # print(f"\n------stage {stage}--------")
        steps = 4 ** stage
        numPerGroup = steps * 4
        groups = inputNum // numPerGroup
        for i in range(groups):
            baseIdx = i * numPerGroup
            for j in range(steps):
                idx = baseIdx + j
                w_re = np.cos(2 * np.pi * np.arange(4) / numPerGroup * j)
                w_im = np.sin(2 * np.pi * np.arange(4) / numPerGroup * j)
                re_comb = np.array((inputDataRe[idx], inputDataRe[idx + steps], inputDataRe[idx + 2 * steps], inputDataRe[idx + 3 * steps]))
                im_comb = np.array((inputDataImag[idx], inputDataImag[idx + steps], inputDataImag[idx + 2 * steps], inputDataImag[idx + 3 * steps]))
                re = re_comb * w_re + im_comb * w_im
                im = -re_comb * w_im + im_comb * w_re

                (inputDataRe[idx], inputDataRe[idx + steps], inputDataRe[idx + 2 * steps], inputDataRe[idx + 3 * steps]), \
                    (inputDataImag[idx], inputDataImag[idx + steps], inputDataImag[idx + 2 * steps], inputDataImag[idx + 3 * steps]) = FFT_matrixMul(re, im)

    return inputDataRe, inputDataImag

def FFT_matrixMul(input_data_re, input_data_im):
    output_data_re = np.zeros(4)
    output_data_im = np.zeros(4)

    output_data_re[0] = input_data_re[0] + input_data_re[1] + input_data_re[2] + input_data_re[3]
    output_data_im[0] = input_data_im[0] + input_data_im[1] + input_data_im[2] + input_data_im[3]

    output_data_re[1] = input_data_re[0] + input_data_im[1] - input_data_re[2] - input_data_im[3]
    output_data_im[1] = input_data_im[0] - input_data_re[1] - input_data_im[2] + input_data_re[3]

    output_data_re[2] = input_data_re[0] - input_data_re[1] + input_data_re[2] - input_data_re[3]
    output_data_im[2] = input_data_im[0] - input_data_im[1] + input_data_im[2] - input_data_im[3]

    output_data_re[3] = input_data_re[0] - input_data_im[1] - input_data_re[2] + input_data_im[3]
    output_data_im[3] = input_data_im[0] + input_data_re[1] - input_data_im[2] - input_data_re[3]

    return output_data_re, output_data_im

def rearrange_fft_radix2_output(inputData, inputNum):
    rearrange = np.zeros(inputNum, dtype=inputData.dtype)
    power = int(np.log2(inputNum))

    for i in range(inputNum):
        iori = i
        idx = 0
        shifts = power - 1
        while shifts >= 0:
            idx += (iori % 2) << shifts
            shifts -= 1
            iori >>= 1

        rearrange[idx] = inputData[i]

    return rearrange


def FFT_Radix2_sequenceIn(inputData, inputNum):
    # assert input % 2 == 0
    layerNum = inputNum
    tmp = np.copy(inputData)

    while layerNum > 1:
        halfLayer = layerNum // 2
        iterNum = inputNum // layerNum
        for i in range(iterNum):
            base = i*layerNum
            # for the top half, add directly
            top = tmp[base: base + halfLayer] + tmp[base + halfLayer: base + layerNum]
            # for the bottom half, mul the twin
            bottom = (tmp[base: base + halfLayer] - tmp[base + halfLayer: base + layerNum]) * np.exp(-1j * 2 * np.pi * np.arange(halfLayer) / layerNum)
            tmp[base: base + halfLayer] = top
            tmp[base + halfLayer: base + layerNum] = bottom
        layerNum = layerNum // 2
    rearrange = rearrange_fft_radix2_output(tmp, inputNum)
    return rearrange


def FFT_Radix4_sequenceIn(inputData, inputNum):
    # assert input % 4 == 0

    layerNum = inputNum
    tmp = np.copy(inputData)

    while layerNum > 1:
        halfLayer = layerNum // 2
        halfhalf = halfLayer // 2
        iterNum = inputNum // layerNum
        for i in range(iterNum):
            base = i*layerNum
            # for the top half, add directly
            top = tmp[base: base + halfLayer] + tmp[base + halfLayer: base + layerNum]
            # for the bottom half, mul the twin
            bottomT = (tmp[base: base + halfhalf] - tmp[base + halfLayer: base + halfLayer + halfhalf])
            bottomB = (tmp[base + halfhalf: base + halfLayer] - tmp[base + halfLayer + halfhalf: base + layerNum]) * (-1j)

            tmp[base: base + halfhalf] = top[: halfhalf] + top[halfhalf:]
            tmp[base + halfhalf: base + halfLayer] = (top[: halfhalf] - top[halfhalf:]) * np.exp(-1j * 2 * np.pi * np.arange(halfhalf) / halfLayer)
            tmp[base + halfLayer: base + halfLayer + halfhalf] = (bottomT + bottomB) * np.exp(-1j * 2 * np.pi * np.arange(halfhalf) / layerNum)
            tmp[base + halfLayer + halfhalf: base + layerNum] = (bottomT - bottomB) * np.exp(-1j * 2 * np.pi * 3 * np.arange(halfhalf) / layerNum)
        layerNum = layerNum // 4
    rearrange = rearrange_fft_radix2_output(tmp, inputNum)
    return rearrange


def RFFT_Radix2(inputData, inputNum):
    newInput = np.ones(inputNum//2, dtype=np.complex64)
    for i in range(0, inputNum, 2):
        newInput[i // 2] = inputData[i] + 1j * inputData[i+1]

    output = FFT_Radix2_sequenceIn(newInput, inputNum // 2)
    output = np.append(output, output[0])
    conjOut = np.conj(output[::-1])
    re = 1/2 * (output + conjOut)  - 1j * 1/2 * (output - conjOut) * np.exp(-1j * 2 * np.pi * np.arange(inputNum//2 + 1) / inputNum)
    return re


def FFT_Radix4_real_storage_sequenceIn(inputReal, inputImag, inputNum):
    # assert input % 4 == 0

    layerNum = inputNum
    tReal = np.copy(inputReal)
    tImag = np.copy(inputImag)

    # input 0q15
    # maxWidth 32 (31 without sign)
    debugReal = []
    debugImag = []

    while layerNum > 1:
        halfLayer = layerNum // 2
        halfhalf = halfLayer // 2
        iterNum = inputNum // layerNum
        for i in range(iterNum):
            base = i*layerNum
            # for the top half, add directly
            topReal = tReal[base: base + halfLayer] + tReal[base + halfLayer: base + layerNum]
            topImag = tImag[base: base + halfLayer] + tImag[base + halfLayer: base + layerNum]

            # for the bottom half, mul the twin
            bottomTReal = (tReal[base: base + halfhalf] - tReal[base + halfLayer: base + halfLayer + halfhalf])
            bottomTImag = (tImag[base: base + halfhalf] - tImag[base + halfLayer: base + halfLayer + halfhalf])

            bottomBReal = (tImag[base + halfhalf: base + halfLayer] - tImag[base + halfLayer + halfhalf: base + layerNum])
            bottomBImag = (-tReal[base + halfhalf: base + halfLayer] + tReal[base + halfLayer + halfhalf: base + layerNum])

            # the first 1/4 part
            tReal[base: base + halfhalf] = (topReal[: halfhalf] + topReal[halfhalf:]) * 1 - (topImag[: halfhalf] + topImag[halfhalf:]) * 0
            tImag[base: base + halfhalf] = (topReal[: halfhalf] + topReal[halfhalf:]) * 0 + (topImag[: halfhalf] + topImag[halfhalf:]) * 1

            # the second 1/4 part
            # gain the parameter
            p = np.exp(-1j * 2 * np.pi * np.arange(halfhalf) / halfLayer)
            pReal, pImag = p.real, p.imag

            tReal[base + halfhalf: base + halfLayer] = (topReal[: halfhalf] - topReal[halfhalf:]) * pReal - (topImag[: halfhalf] - topImag[halfhalf:]) * pImag
            tImag[base + halfhalf: base + halfLayer] = (topReal[: halfhalf] - topReal[halfhalf:]) * pImag + (topImag[: halfhalf] - topImag[halfhalf:]) * pReal

            # the third 1/4 part
            # gain the parameter
            p = np.exp(-1j * 2 * np.pi * np.arange(halfhalf) / layerNum)
            pReal, pImag = p.real, p.imag

            tReal[base + halfLayer: base + halfLayer + halfhalf] = (bottomTReal + bottomBReal) * pReal - (bottomTImag + bottomBImag) * pImag
            tImag[base + halfLayer: base + halfLayer + halfhalf] = (bottomTReal + bottomBReal) * pImag + (bottomTImag + bottomBImag) * pReal

            # the forth 1/4 part
            # gain the parameter
            p = np.exp(-1j * 2 * np.pi * 3 * np.arange(halfhalf) / layerNum)
            pReal, pImag = p.real, p.imag

            tReal[base + halfLayer + halfhalf: base + layerNum] = (bottomTReal - bottomBReal) * pReal - (bottomTImag - bottomBImag) * pImag
            tImag[base + halfLayer + halfhalf: base + layerNum] = (bottomTReal - bottomBReal) * pImag + (bottomTImag - bottomBImag) * pReal
        # print(tReal)
        # p = np.exp(-1j * 2 * np.pi * np.arange(halfhalf*2) / layerNum)
        # pReal, pImag = p.real, p.imag
        # print("_____________________________________")
        # print(layerNum)
        # print(pReal)
        # print(pImag)
        debugReal.append(tReal.copy())
        debugImag.append(tImag.copy())
        layerNum = layerNum // 4
    rearrangeReal = rearrange_fft_radix2_output(tReal, inputNum)
    rearrangeImag = rearrange_fft_radix2_output(tImag, inputNum)
    return rearrangeReal + 1j * rearrangeImag, debugReal, debugImag


def FFT_Radix4_quantize_sequenceIn(inputReal, inputImag, inputNum, inputQuantize):
    # assert input % 4 == 0

    layerNum = inputNum
    tReal = np.copy(inputReal)
    tImag = np.copy(inputImag)

    layerIdx = 0
    # input 0q15
    # maxWidth 32 (31 without sign)
    debugReal = []
    debugImag = []

    while layerNum > 1:
        halfLayer = layerNum // 2
        halfhalf = halfLayer // 2
        iterNum = inputNum // layerNum

        # generate the quantize parameter
        pReal0, pImag0 = np.ones(halfhalf), np.zeros(halfhalf)
        p = np.exp(-1j * 2 * np.pi * np.arange(halfhalf) / halfLayer)
        pReal1, pImag1 = p.real, p.imag
        p = np.exp(-1j * 2 * np.pi * np.arange(halfhalf) / layerNum)
        pReal2, pImag2 = p.real, p.imag
        p = np.exp(-1j * 2 * np.pi * 3 * np.arange(halfhalf) / layerNum)
        pReal3, pImag3 = p.real, p.imag

        pReal = np.concat((pReal0, pReal1, pReal2, pReal3))
        pImag = np.concat((pImag0, pImag1, pImag2, pImag3))
        if layerNum != 4:
            qMax = 2 ** inputQuantize[layerIdx]
            pReal = np.round(pReal * qMax).astype(np.int64)
            pReal = np.clip(pReal, -qMax+1, qMax-1).astype(np.int32)
            pImag = np.round(pImag * qMax).astype(np.int64)
            pImag = np.clip(pImag, -qMax+1, qMax-1).astype(np.int32)
        else:
            pReal = np.round(pReal).astype(np.int32)
            pImag = np.round(pImag).astype(np.int32)
        # print("parameter: ")
        # print(pReal)
        # print(pImag)
        for i in range(iterNum):
            base = i*layerNum
            # if layerNum == inputNum:
            # # for the top half, add directly
            #     topReal = (tReal[base: base + halfLayer] + tReal[base + halfLayer: base + layerNum]) >> 1
            #     topImag = (tImag[base: base + halfLayer] + tImag[base + halfLayer: base + layerNum]) >> 1

            #     # for the bottom half, mul the twin
            #     bottomTReal = (tReal[base: base + halfhalf] - tReal[base + halfLayer: base + halfLayer + halfhalf]) >> 1
            #     bottomTImag = (tImag[base: base + halfhalf] - tImag[base + halfLayer: base + halfLayer + halfhalf]) >> 1

            #     bottomBReal = (tImag[base + halfhalf: base + halfLayer] - tImag[base + halfLayer + halfhalf: base + layerNum]) >> 1
            #     bottomBImag = (-tReal[base + halfhalf: base + halfLayer] + tReal[base + halfLayer + halfhalf: base + layerNum]) >> 1
            # else:
            # for the top half, add directly
            topReal = (tReal[base: base + halfLayer] + tReal[base + halfLayer: base + layerNum])
            topImag = (tImag[base: base + halfLayer] + tImag[base + halfLayer: base + layerNum])

            # for the bottom half, mul the twin
            bottomTReal = (tReal[base: base + halfhalf] - tReal[base + halfLayer: base + halfLayer + halfhalf])
            bottomTImag = (tImag[base: base + halfhalf] - tImag[base + halfLayer: base + halfLayer + halfhalf])

            bottomBReal = (tImag[base + halfhalf: base + halfLayer] - tImag[base + halfLayer + halfhalf: base + layerNum])
            bottomBImag = (-tReal[base + halfhalf: base + halfLayer] + tReal[base + halfLayer + halfhalf: base + layerNum])

            # the first 1/4 part
            tReal[base: base + halfhalf] = ((topReal[: halfhalf] + topReal[halfhalf:]) >> 1) * pReal[: halfhalf] - ((topImag[: halfhalf] + topImag[halfhalf:]) >> 1) * pImag[: halfhalf]
            tImag[base: base + halfhalf] = ((topReal[: halfhalf] + topReal[halfhalf:]) >> 1) * pImag[: halfhalf] + ((topImag[: halfhalf] + topImag[halfhalf:]) >> 1) * pReal[: halfhalf]

            # the second 1/4 part
            # gain the parameter
            tReal[base + halfhalf: base + halfLayer] = ((topReal[: halfhalf] - topReal[halfhalf:]) >> 1) * pReal[halfhalf: halfLayer] - ((topImag[: halfhalf] - topImag[halfhalf:]) >> 1) * pImag[halfhalf: halfLayer]
            tImag[base + halfhalf: base + halfLayer] = ((topReal[: halfhalf] - topReal[halfhalf:]) >> 1) * pImag[halfhalf: halfLayer] + ((topImag[: halfhalf] - topImag[halfhalf:]) >> 1) * pReal[halfhalf: halfLayer]

            # the third 1/4 part
            # gain the parameter
            tReal[base + halfLayer: base + halfLayer + halfhalf] = ((bottomTReal + bottomBReal) >> 1) * pReal[halfLayer: halfLayer+halfhalf] - ((bottomTImag + bottomBImag) >> 1) * pImag[halfLayer: halfLayer+halfhalf]
            tImag[base + halfLayer: base + halfLayer + halfhalf] = ((bottomTReal + bottomBReal) >> 1) * pImag[halfLayer: halfLayer+halfhalf] + ((bottomTImag + bottomBImag) >> 1) * pReal[halfLayer: halfLayer+halfhalf]

            # the forth 1/4 part
            # gain the parameter
            tReal[base + halfLayer + halfhalf: base + layerNum] = ((bottomTReal - bottomBReal) >> 1) * pReal[halfLayer+halfhalf: ] - ((bottomTImag - bottomBImag) >> 1) * pImag[halfLayer+halfhalf: ]
            tImag[base + halfLayer + halfhalf: base + layerNum] = ((bottomTReal - bottomBReal) >> 1) * pImag[halfLayer+halfhalf: ] + ((bottomTImag - bottomBImag) >> 1) * pReal[halfLayer+halfhalf: ]

        layerIdx += 1
        # debugReal.append(tReal / (2 ** (30-(layerIdx)-1)))
        # debugImag.append(tImag / (2 ** (30-(layerIdx)-1)))
        # print(tReal / (2 ** (30-layerIdx)))
        tReal = tReal >> (inputQuantize[layerIdx])
        tImag = tImag >> (inputQuantize[layerIdx])
        layerNum = layerNum // 4
    # for i in range(256):
    #     print(f"{i}, {tReal[i]}, {tImag[i]},")
    rearrangeReal = rearrange_fft_radix2_output(tReal, inputNum)
    rearrangeImag = rearrange_fft_radix2_output(tImag, inputNum)
    return rearrangeReal, rearrangeImag, (rearrangeReal / (2**(30-(layerIdx))) + 1j * rearrangeImag / (2**(30-(layerIdx))))    # 5q26

def save_numpy_to_coe_simple(np_array, filename="memory.coe"):
    """
    简化版：直接将numpy数组保存为COE文件
    """
    # 转换为16位无符号整数（自动处理2的补码）
    uint16_data = np_array.astype(np.uint16)

    with open(filename, 'w') as f:
        f.write("memory_initialization_radix=16;\n")
        f.write("memory_initialization_vector=\n")

        for i, value in enumerate(uint16_data):
            if i == len(uint16_data) - 1:
                f.write(f"{value:04X};\n")
            else:
                f.write(f"{value:04X},\n")

    print(f"COE文件已保存: {filename}, size: {uint16_data.size}")
    return filename

def parameter_saved(inputNum, inputQuantize):
    layerNum = inputNum
    layerIdx = 0
    lstp = np.array([])
    while layerNum > 4:
        halfLayer = layerNum // 2
        halfhalf = halfLayer // 2

        # generate the quantize parameter
        pReal0, pImag0 = np.ones(halfhalf), np.zeros(halfhalf)
        p = np.exp(-1j * 2 * np.pi * np.arange(halfhalf) / halfLayer)
        pReal1, pImag1 = p.real, p.imag
        p = np.exp(-1j * 2 * np.pi * np.arange(halfhalf) / layerNum)
        pReal2, pImag2 = p.real, p.imag
        p = np.exp(-1j * 2 * np.pi * 3 * np.arange(halfhalf) / layerNum)
        pReal3, pImag3 = p.real, p.imag

        pReal = np.concat((pReal0, pReal1, pReal2, pReal3))
        pImag = np.concat((pImag0, pImag1, pImag2, pImag3))
        if layerNum != 4:
            qMax = 2 ** inputQuantize[layerIdx]
            pReal = np.round(pReal * qMax).astype(np.int64)
            pReal = np.clip(pReal, -qMax, qMax-1).astype(np.int16)
            pImag = np.round(pImag * qMax).astype(np.int64)
            pImag = np.clip(pImag, -qMax, qMax-1).astype(np.int16)
        else:
            pReal = np.round(pReal).astype(np.int16)
            pImag = np.round(pImag).astype(np.int16)
        layerIdx += 1
        layerNum = layerNum // 4
        # lstp = np.concat((lstp, pReal, pImag))
        lstp = np.concat((lstp, pReal[halfLayer: halfLayer + halfhalf], np.array([0])))
    save_numpy_to_coe_simple(lstp, filename="memory2.coe")

def parameter_analysis(inputNum):
    layers = int(np.log2(inputNum) / 2)
    qlist = []
    for i in range(layers, 0, -1):
        p = np.exp(-1j * 2 * np.pi * np.arange(4**i / 2) / 4**i)
        print(f"\n---------parameter of layer {layers - i}, from {4**i} -> {4**i // 4}----------")
        print(f"\nin float format")
        print("real:")
        print(p.real)
        print("imag:")
        print(p.imag)
        realMaxDiff = np.min(np.abs(np.diff(p.real)))
        imagMaxDiff = np.min(np.abs(np.diff(p.imag)))
        print("the max different of real: ", realMaxDiff)
        print("the max different of imag: ", imagMaxDiff)
        maxDiff = max(realMaxDiff, imagMaxDiff)     # actually they should be same

        q = 0
        if i != 1:
            for j in range(31, -1, -1):
                # print(1 / 2**i)
                # print(maxDiff * (2**i))
                # print()
                if maxDiff * (2**j) > 8:
                    q = j
        print("chose q :", q)
        print("least count :", 1 / 2**q)
        print(maxDiff * (2**q), 1 / (maxDiff * (2**q)))

        qReal = np.round(p.real * (2**q))
        p.real[4**i // 4] = 0
        qImag = np.round(p.imag * (2**q))
        realAbsDiff = np.abs(qReal / (2 ** q) - p.real)
        imagAbsDiff = np.abs(qImag / (2 ** q) - p.imag)
        realRelativeDiff = realAbsDiff / np.abs(p.real)
        imagRelativeDiff = imagAbsDiff / np.abs(p.imag)
        # print("contrast: ori, after quantize, absDiff, relativeDiff")
        # print(p.real)
        # print(qReal / 2**q)
        # print(realAbsDiff)
        # print(realRelativeDiff)
        # print()
        # print(p.imag)
        # print(qImag)
        # print(imagAbsDiff)
        # print(imagRelativeDiff)
        # print()
        print("relative error:")
        print(np.nanmax(realRelativeDiff))
        print(np.nanmax(imagRelativeDiff))
        qlist.append(q)
    return np.array(qlist)

if __name__ == "__main__":
    fftPoints = 256

    inputReal1 = np.arange(fftPoints) * 8
    inputReal1 = np.clip(inputReal1, -2**15, 2**15-1).astype(np.int32)
    inputImag1 = np.zeros(fftPoints)
    inputImag1 = np.clip(inputImag1, -2**15, 2**15-1).astype(np.int32)

    inputReal2 = -np.arange(fftPoints) * 16 + 256 * 16
    inputReal2 = np.clip(inputReal2, -2**15, 2**15-1).astype(np.int32)
    inputImag2 = np.zeros(fftPoints)
    inputImag2 = np.clip(inputImag2, -2**15, 2**15-1).astype(np.int32)

    inputReal3 = np.arange(fftPoints) * 32 - 256 * 7
    inputReal3 = np.clip(inputReal3, -2**15, 2**15-1).astype(np.int32)
    inputImag3 = np.zeros(fftPoints)
    inputImag3 = np.clip(inputImag3, -2**15, 2**15-1).astype(np.int32)

    inputReal4 = np.arange(fftPoints) * 32 - 63 * 29
    inputReal4 = np.clip(inputReal4, -2**15, 2**15-1).astype(np.int32)
    inputImag4 = -np.arange(fftPoints) * 11 + 88 * 14
    inputImag4 = np.clip(inputImag4, -2**15, 2**15-1).astype(np.int32)

    inputReal5 = np.arange(fftPoints) * 25 - 219
    inputReal5 = np.clip(inputReal5, -2**15, 2**15-1).astype(np.int32)
    inputImag5 = -np.arange(fftPoints) * 19 + 325
    inputImag5 = np.clip(inputImag5, -2**15, 2**15-1).astype(np.int32)

    # q = parameter_analysis(fftPoints)
    # print(q)
    q = np.array([15, 11, 7, 0, 0])

    # ignore the overflower of any add
    vsqrt_cordic = np.vectorize(cordic_magnitude_fixed_q5_10)
    # nprData = np.fft.fft(input.astype(np.complex64))
    qReal1, qImag1, fRe1 = FFT_Radix4_quantize_sequenceIn(inputReal1, inputImag1, fftPoints, q)
    qReal2, qImag2, fRe2 = FFT_Radix4_quantize_sequenceIn(inputReal2, inputImag2, fftPoints, q)
    qReal3, qImag3, fRe3 = FFT_Radix4_quantize_sequenceIn(inputReal3, inputImag3, fftPoints, q)
    qReal4, qImag4, fRe4 = FFT_Radix4_quantize_sequenceIn(inputReal4, inputImag4, fftPoints, q)
    qReal5, qImag5, fRe5 = FFT_Radix4_quantize_sequenceIn(inputReal5, inputImag5, fftPoints, q)
    # 5q26
    q_cordic = 8
    shiftFFT = 12
    qM1, _ = vsqrt_cordic(qReal1 >> shiftFFT, qImag1 >> shiftFFT, q_cordic)
    qM2, _ = vsqrt_cordic(qReal2 >> shiftFFT, qImag2 >> shiftFFT, q_cordic)
    qM3, _ = vsqrt_cordic(qReal3 >> shiftFFT, qImag3 >> shiftFFT, q_cordic)
    qM4, _ = vsqrt_cordic(qReal4 >> shiftFFT, qImag4 >> shiftFFT, q_cordic)
    qM5, _ = vsqrt_cordic(qReal5 >> shiftFFT, qImag5 >> shiftFFT, q_cordic)
    a = (qReal5[0] >> 12)
    print(a)
    b = (qImag5[0] >> 12)
    print(b)
    print(cordic_magnitude_fixed_q5_10(a, b, 8))
    print(f"{(qReal5[0] >> 12).astype(np.uint32):#X}, {(qImag5[0] >> 12).astype(np.uint32):#X}")
    # for qm in (qM1[: fftPoints//2 + 1], qM2[: fftPoints//2 + 1], qM3[: fftPoints//2 + 1], qM4[: fftPoints//2 + 1], qM5[: fftPoints//2 + 1]):
    #     for i in range(len(qm)):
    #         print(f"{i}, {qm[i]},")

    fM1 = qM1 / (2 ** ((26 - shiftFFT) + q_cordic))
    fM2 = qM2 / (2 ** ((26 - shiftFFT) + q_cordic))
    fM3 = qM3 / (2 ** ((26 - shiftFFT) + q_cordic))
    fM4 = qM4 / (2 ** ((26 - shiftFFT) + q_cordic))
    fM5 = qM5 / (2 ** ((26 - shiftFFT) + q_cordic))


    print(np.max(np.abs(np.abs(fM1) - np.abs(fRe1))))
    print(np.max(np.abs(np.abs(fM2) - np.abs(fRe2))))
    print(np.max(np.abs(np.abs(fM3) - np.abs(fRe3))))
    print(np.max(np.abs(np.abs(fM4) - np.abs(fRe4))))
    print(np.max(np.abs(np.abs(fM5) - np.abs(fRe5))))

    print(np.max(np.abs(np.abs(fM1) - np.abs(fRe1)) / np.abs(fRe1)))
    print(np.max(np.abs(np.abs(fM2) - np.abs(fRe2)) / np.abs(fRe2)))
    print(np.max(np.abs(np.abs(fM3) - np.abs(fRe3)) / np.abs(fRe3)))
    print(np.max(np.abs(np.abs(fM4) - np.abs(fRe4)) / np.abs(fRe4)))
    print(np.max(np.abs(np.abs(fM5) - np.abs(fRe5)) / np.abs(fRe5)))

    # parameter_saved(fftPoints, np.concat((q, np.array([0]))))

    # re1 = np.fft.fft((inputReal1+1j*inputImag1) / (2**15))
    # re2 = np.fft.fft((inputReal2+1j*inputImag2) / (2**15))
    # re3 = np.fft.fft((inputReal3+1j*inputImag3) / (2**15))
    # re4 = np.fft.fft((inputReal4+1j*inputImag4) / (2**15))
    # re5 = np.fft.fft((inputReal5+1j*inputImag5) / (2**15))
    # print(np.max(np.abs(np.abs(re1) - np.abs(fRe1))))
    # print(np.max(np.abs(np.abs(re2) - np.abs(fRe2))))
    # print(np.max(np.abs(np.abs(re3) - np.abs(fRe3))))
    # print(np.max(np.abs(np.abs(re4) - np.abs(fRe4))))
    # print(np.max(np.abs(np.abs(re5) - np.abs(fRe5))))
    import matplotlib.pyplot as plt
    inputReal1 = np.array([     0,  15446,  27245,  32609,  30273,  20787,   6393,  -9512, -23170, -31356,
 -32137, -25329, -12539,   3212,  18204,  28898,  32767,  28898,  18204,   3212,
 -12539, -25329, -32137, -31356, -23170,  -9512,   6393,  20787,  30273,  32609,
  27245,  15446,      0, -15446, -27245, -32609, -30273, -20787,  -6393,   9512,
  23170,  31356,  32137,  25329,  12539,  -3212, -18204, -28898, -32767, -28898,
 -18204,  -3212,  12539,  25329,  32137,  31356,  23170,   9512,  -6393, -20787,
 -30273, -32609, -27245, -15446,      0,  15446,  27245,  32609,  30273,  20787,
   6393,  -9512, -23170, -31356, -32137, -25329, -12539,   3212,  18204,  28898,
  32767,  28898,  18204,   3212, -12539, -25329, -32137, -31356, -23170,  -9512,
   6393,  20787,  30273,  32609,  27245,  15446,      0, -15446, -27245, -32609,
 -30273, -20787,  -6393,   9512,  23170,  31356,  32137,  25329,  12539,  -3212,
 -18204, -28898, -32767, -28898, -18204,  -3212,  12539,  25329,  32137,  31356,
  23170,   9512,  -6393, -20787, -30273, -32609, -27245, -15446,      0,  15446,
  27245,  32609,  30273,  20787,   6393,  -9512, -23170, -31356, -32137, -25329,
 -12539,   3212,  18204,  28898,  32767,  28898,  18204,   3212, -12539, -25329,
 -32137, -31356, -23170,  -9512,   6393,  20787,  30273,  32609,  27245,  15446,
      0, -15446, -27245, -32609, -30273, -20787,  -6393,   9512,  23170,  31356,
  32137,  25329,  12539,  -3212, -18204, -28898, -32767, -28898, -18204,  -3212,
  12539,  25329,  32137,  31356,  23170,   9512,  -6393, -20787, -30273, -32609,
 -27245, -15446,      0,  15446,  27245,  32609,  30273,  20787,   6393,  -9512,
 -23170, -31356, -32137, -25329, -12539,   3212,  18204,  28898,  32767,  28898,
  18204,   3212, -12539, -25329, -32137, -31356, -23170,  -9512,   6393,  20787,
  30273,  32609,  27245,  15446,      0, -15446, -27245, -32609, -30273, -20787,
  -6393,   9512,  23170,  31356,  32137,  25329,  12539,  -3212, -18204, -28898,
 -32767, -28898, -18204,  -3212,  12539,  25329,  32137,  31356,  23170,   9512,
  -6393, -20787, -30273, -32609, -27245, -15446], dtype=np.int32) // 8 * (1 - np.cos(2 * np.pi * np.arange(256) / 256))
    inputReal1 = inputReal1.astype(np.int32)
    inputReal1 = np.concat((inputReal1[13:], inputReal1[:13]))
    inputImag1 = np.zeros(fftPoints)
    inputImag1 = np.clip(inputImag1, -2**15, 2**15-1).astype(np.int32)
    qReal1, qImag1, fRe1 = FFT_Radix4_quantize_sequenceIn(inputReal1, inputImag1, fftPoints, q)

    qReal1 = np.abs(qReal1)
    qImag1 = np.abs(qImag1)
    qM1, _ = vsqrt_cordic(qReal1.astype(np.int32) >> shiftFFT, qImag1.astype(np.int32) >> shiftFFT, q_cordic)
    fM1 = qM1 / (2 ** ((26 - shiftFFT) + q_cordic))

    re1 = np.fft.fft((inputReal1+1j*inputImag1) / (2**15))
    plt.figure(figsize=(8, 6))

    plt.plot(np.abs(re1), linewidth=0.5)
    plt.show()
    print(np.max(np.abs(np.abs(re1) - np.abs(fM1)) / np.abs(re1).max()))
    print(np.argmax(np.abs(fM1[: 129])))
    print("-------")
    for i in range(256):
        print(f"{(inputReal1[i] & 0xFFFF):x}")
    print("-------------------------")
    for i in range(129):
        print(f"{i}, {qM1[i]},")
