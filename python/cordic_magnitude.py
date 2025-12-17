import math
import numpy as np

# TODO: format the code

# Q5.10 定点参数
Q = 12
SCALE = 1 << Q
CORDIC_K = 0.6072529350088812561694

def analysis_cordic_K():
    for j in range(16, -1, -1):
        print("q = ", j)
        print(1 / 2**j)
        q = int(round(CORDIC_K * (2**j)))
        print(q)
        print(abs(q / 2**j - CORDIC_K) / CORDIC_K)


def to_fixed(f):
    """float -> Q5.10"""
    return int(round(f * SCALE))

def to_float(fi):
    """Q5.10 -> float"""
    return fi / SCALE

def cordic_magnitude_fixed_q5_10(x_in, y_in, q=12, iterations=16):
    """
    定点 CORDIC 模长计算 (Q5.10)
    x_in, y_in: 有符号16位Q5.10输入
    返回: 模长 (Q5.10)
    """
    x = x_in
    y = y_in

    for i in range(iterations):
        if y >= 0:
            x_new = x + (y >> i)
            y_new = y - (x >> i)
        else:
            x_new = x - (y >> i)
            y_new = y + (x >> i)
        x, y = x_new, y_new
        print(x, ";", y, end="\t")
    print()

    # 缩放补偿
    # print("output in q", x)
    q_cordic = int(round(CORDIC_K * (2**q)))
    q_x_scaled = x * q_cordic
    x_scaled = q_x_scaled / (2**(q + Q))
    # x_scaled = int(x * CORDIC_K)
    # print("output in q with K", x_scaled)
    return q_x_scaled, x_scaled

def cordic_magnitude(x, y, iterations=16):
    """
    使用 CORDIC 算法计算向量 (x, y) 的模长。

    参数:
        x, y: 输入向量分量
        iterations: 迭代次数，越大精度越高

    返回:
        magnitude: 向量的模长
    """

    # 预计算 arctan(2^-i)
    angles = [math.atan(2**-i) for i in range(iterations)]

    # 初始值
    xi, yi = x, y
    zi = 0.0

    for i in range(iterations):
        di = -1 if yi > 0 else 1
        x_next = xi - di * (yi * (2 ** -i))
        y_next = yi + di * (xi * (2 ** -i))
        z_next = zi - di * angles[i]
        xi, yi, zi = x_next, y_next, z_next

    # CORDIC 的缩放常数
    K = 1.0
    for i in range(iterations):
        K *= 1 / math.sqrt(1 + 2 ** (-2 * i))

    # 模长为 x 分量乘以 K
    magnitude = xi * K
    return magnitude


# ✅ 测试
if __name__ == "__main__":
    analysis_cordic_K()

    test_vectors = [
        (3, 4),     # 结果应为 5
        (0.4, 0.09),     # 结果应为 5
        (1, 1),     # sqrt(2)
        (10, 0),    # 10
        (12192 >> 12, 0),    # 10
    ]

    for fx, fy in test_vectors:
        x_fixed = to_fixed(fx)
        y_fixed = to_fixed(fy)
        print("input in q", x_fixed, y_fixed)
        r_fixed, r_float = cordic_magnitude_fixed_q5_10(x_fixed, y_fixed, 8)
        print("-----", r_fixed)
        r_exact = math.hypot(fx, fy)
        print("exact in f", r_exact)
        print("exact in q", to_fixed(r_exact))
        print(f"\nx={fx:.4f}, y={fy:.4f} | CORDIC={r_float:.6f}, Exact={r_exact:.6f}, Error={abs(r_float - r_exact):.6e}\n")

    tmp = cordic_magnitude_fixed_q5_10(np.int32(0x5bfe1), np.uint32(0XFFFBEFF9).astype(np.int32), 8)
    print(tmp)
    # for x, y in test_vectors:
    #     cordic_val = cordic_magnitude(x, y)
    #     exact_val = math.hypot(x, y)
    #     print(f"Input: ({x:.3f}, {y:.3f}) | CORDIC: {cordic_val:.6f} | Exact: {exact_val:.6f} | Error: {abs(cordic_val - exact_val):.6e}")

