Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361206;
	b=H6Cfq/LBGlHRynnGetnMZ8Gc6YqSZG4+gUPh6lLMvlw/lE4CReUzXeyI3qpX4qevzIBa
	 /MBlFRpzVzUH2G/FuvvIbTxCe92Bz2PvX4muxzAGjCvf0fNLjtefbXsSoxbMz5/w5wL3C
	 vZTFXGdiyHhaFH6XixqgbN+sJp+uffFjIzg/IOgWF6twkqvfspFyfTKSgxMja1btsETtp
	 fvdruLfB7XvUsx6qC7XmBA8yqO38iJhHZto25bSw4j31ITrJbcIBrSRrPVxwFDuHyyHOT
	 bQ/XWZaS1MBg10bZuYKwD9eouy0fCr9VCrVZGJJzW8JAnWrr6AjXKZZpv+3G9HHl3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361206;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Frgc5623AWz/9D5BXDM39KkDzUDoaGAdSOnvbJegl80=;
	b=FlvtpSRFougEo15j6MwVEao9PK+pD8qmL7XHL+aAGz69ZeLcInPHTw6v7xoT3m+watYY
	 m/DmR6cBIDB26/+MlSmuo2mQjxr7P1Q1PtMEpc3SW6PZ/KMuhXkYXyboZYGm7DW3ix4hP
	 jW02lZEuUL8OF6NRysj3mgiqaAw/IGk/W9YVEfdROY3yGGUC8A3GNs5Zh5WCvSQ3zkOxr
	 +KKUFF9RGbN5m5eiTxWQFqjM4lgdZoZmdmgQoz7R8IvlrXODDFEXZosyAFIC/uc+dvZSp
	 luLUnFut+A2kUJFngHMMreiCa2xbcMwe5B30nLXZKZfVSVIVXMkc3l/8aEIlouvVHvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pnoJEwyg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvARGqZu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD4B606A31F
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pnoJEwyg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvARGqZu
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7v2Mq1747378
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:46:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Frgc5623AWz/9D5BXDM39K
	kDzUDoaGAdSOnvbJegl80=; b=pnoJEwyg+AkuhpEPe7QZ+0/qLu/eneGhLNuQOe
	e3xH1a6fRyielqbLChPkbpe7w2ywAmztPKxBftIVM5CTrp5JKzbxJ/TVPM9NPYNL
	qJsxcZPd7F6s4Hh/T7QK4cXjWZSbzYCNguxufpO3BgQqPw8IBzLnhe8ZlE631KaB
	a4H/wSNKbNbC4OG/WIvtXWc7MF4oVwT1hhhCQeXwTcddl2lZX++QZdyd7yDg5hXk
	aGUr3ANv4QvMdASEhoJrNkd6cSlV+yNcSJS2NMVcychdaW0PljaxIvZz8D9UK/Rp
	x4LPPklf0QQARijeh3ooLd5HC+ahk9PQ2Jg3CrqSK2Q1slBg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjt2gb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 08:46:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c91069873so847654185a.2
        for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 00:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798361203; x=1798966003; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Frgc5623AWz/9D5BXDM39KkDzUDoaGAdSOnvbJegl80=;
        b=TvARGqZuSXsothq5EQYIy4Qi4CymMWnD/aBT23qqluE0YKvRxOLlhMX1r3F23k/lgM
         rPzODG3teO+btdvHMJ/BjMfxPFfZO/z8Hb8YX6CL2z8VpJ8vRny0nTYK255+Wv7TcxTC
         +vsJ3R+S/+ru10bGJH+MYn8zk4G7snWhAuvccgIrziN2/rkULSCkqDNYrJcwF0VJILD8
         5MlRYeUnSzgBhKM+bADUtK6cQPBamHK+QN4YjD99G3lSsWtmqjIf2rVCmhYCi9vs3p/G
         DeVzSGEf0VN/G9YFAke+4g1TI1XC9PN0b7BqARoo/LCLCU5n4Kq8VQyomHI1VORbPvfF
         sYYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798361203; x=1798966003;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Frgc5623AWz/9D5BXDM39KkDzUDoaGAdSOnvbJegl80=;
        b=hO5XLBFrUNsXuoHD+y93yH02oLOfBQ6Pckfj749tj0tbOD/fdok0m9JwGBjo5xPutm
         uO8ZJGRBeJd31AziK2Zl9liUPc24mKUAHXtlRclsOHE7ddMFIKjNKVUiqqqkRDiJ69EP
         fufpQHFihEMMOjsqfgtrflhqeevGCqKImiCOqmRafIemCkosES8VwZRWc9VBqZeoJKak
         0zdKQ2dP9DzPqjN254ars1h6xyYlFciMMC/YQNKD2xpV5JwVZ/dlCdNuji3jD1imoZOd
         bcNZq8wODrsJRc/RKNnAN+Hx4WRPEqtX8ftUJZSHkH8NVvj7S7AaVYR/6pkZyI+IhoMN
         ss2g==
X-Forwarded-Encrypted: i=1; AL+hErFo6dSe3dVe9w8bgOzN7ZPtHkxQ8j65N5bPFBgpf8KMtDgaMaVueM7UHlThGcH3Q4Dod0iGBoIJw1d4hEKA6VCB@vger.kernel.org
X-Gm-Message-State: AB4q+uGe7cb9ctlpe+LtV1e5TNe31y61018KCV8zcebq8+bG7NIzaecj
	BxyGUUsJu4xdefS5PNbupHUMXFM0lnmTl1E3TTBXMHovDCBY10r2BDpO+L5tmLVgWugmKTYQ2bc
	enjZZdRHZvZ/6xFjnc0O4SkOPF+QkPCX2wHLEzFOmFMnAi0Lgw0sF7WexwuDbFM2BCIXrNVUl
X-Gm-Gg: AZFdTZfRXtSbCk5lj3O5vKgHMVnsL82cNa+EAtVxLQMKn6ihzN5RdiYUkly4NJFak/j
	K3rToBEo1n7mkWfsN6iFj3zYXnWuO+k68z7We82yBHVLkR3TJ+67VZBbUTa0QM/EI334U2jWHjB
	+5g0QCu+cDh9fe5/ccVa6vXMpm5vowc6SxK2msG90Vk/JWv2nIPEM+dDl4hCa9R1UkULFAj9kT9
	Yg2E+NUO9VFAknPcVzCBSQH0dRUV/3iVYQYvNjogKJe3y61WzQX8I+PZOVSkIFRH8Zo3rnAC4ll
	rYdq2UbNdsQGVE2sC0JJDyexqKL5QxZnFLoUWQUSfWDydEh+fB9Kgk4XjdRPpqTozDxUPq5HEWm
	OOE4riC3ojQ53MCVgT37ugfhX60sy3fbwAYC/dTfmaExUFozqF9tRQ5QuDnbgg3Pa8d2KgoHvKg
	N5Fl/kWDITfAuyTS6BEF2vYJBKgWJj5/N6Yye5nmqZ0BodWGiIsH/6JTVjYAJ0KdffQIx1IBjE
X-Received: by 2002:a05:620a:4c96:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-9562cbada5cmr2045032485a.46.1798361202845;
        Sun, 27 Dec 2026 00:46:42 -0800 (PST)
X-Received: by 2002:a05:620a:4c96:b0:94a:9a6f:a9d2 with SMTP id af79cd13be357-9562cbada5cmr2045030685a.46.1798361202343;
        Sun, 27 Dec 2026 00:46:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17072521fa.25.2026.12.27.00.46.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:46:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/5] remoteproc: qcom: Feed the SDM845 SLPI IMU its CLKIN
 clock
Date: Sun, 27 Dec 2026 10:42:30 +0200
Message-Id: <20261227-sdm845-imu-clk-v1-0-13d6b5290782@oss.qualcomm.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHbPMGsC/y2N227CMBAFfyXyM5bi9foSfqXiwbteg1sCNE6qS
 oh/ryk8jjRnzl01Wao0tR/uapGf2ur10sHsBsWndDmKrrmzghG8AQi65Tmi03XeNJ+/tE8Uhcw
 UQEbVR7dFSv39D34cXtw2+hRen5W3scj31p/Wl6ZuaeVT/9kPwQTnMcYxTEzFJvQCKRAAGhyzk
 LdSzITTs0OpiebrPNe1DxGIHRXDBjJyij6LzegKW4shRGMt5OxQHR6PPwc5l8z0AAAA
X-Change-ID: 20261227-sdm845-imu-clk-6ab8eb1972e0
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Mike Turquette <mturquette@linaro.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2651;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vUs5VB5KOfR8w03M+ATvphK31DGlLKq3aeMgVXUck34=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMNBnM/pd4VCTf3GS/4sx9jWDkb/zF3wrZm34I
 18v5NSeB76JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDQZwAKCRCLPIo+Aiko
 1czFCACF7uCjbPTZXX/nUqPlEiL87HpRpw6ddyhhr7N32kjQTKm0C8J9FIOpoj0tJEOyRclgDA7
 p9HGBq3bZfoPu1QOoV6svosdlbLSGNy20i5RvoApI9SBqG4tuTVzEaRj6qYWn4qhYyA4ZM+av2p
 oCqi/jlZZmC8FN+IL6x9Inqev9TQH5nFyAW9fB4Y6mh7vSQFvFvudIeBZ02PAlpAaLPVqI0yKQ+
 oo+uTp9a3xGgOqKKElA0wia5gEXU5fKUxS0r4MxXY2qFJaDPWi3B20+0D34ZMGOqihqyMaqHmjO
 QsZxP1YlZIK++mhvR+Z15LWikIOic65bMXcnqpJyM37uP70F
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfX1CVtCGU4OSBs
 4KnRFeVv/xnSwsghlmgSd5FK7DaixHHbwU32x5U4hovs3KBFe/WEDfWGVLHe6cGfkDGeCZYQM76
 7YxjaQTJ77BVeR19pQ0dTrONcR/kk5o=
X-Proofpoint-ORIG-GUID: xea-50CPtW2cDAMIW1KRUsypZ3_8dSVO
X-Proofpoint-GUID: xea-50CPtW2cDAMIW1KRUsypZ3_8dSVO
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b30d073 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=W6ECqNH7cMBAUVYJp3cA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzNCBTYWx0ZWRfXz9w4mSxzpy89
 7omirztbItWJNd9Leb6eDGD6oelxcQTxkAsDHzKaDz4mDLmLwMkZ+e83h5kkU27oJFnqkShxmiN
 k/3uv6zqpMGIb+N/j63TIgHVTk1+wYgdFqPX0Ez03fwX0bv0Bi4M3hvRkdNaHIuIfKatePQT4ye
 U5ZTA2b7zfB29+Wl7c1yM8AZIg/Kawb1GmxRf5aRVJirvQH+FLpxX+O29amThEqmUpnYeFf+Or0
 VS7IUCroOanTgJURCa4b8nNk/91WC1GP3rOGZV6vi/ClNhAgPWeeIHIOk6vtktq84GR1yzeFFlZ
 BgzoDklJRBVSI5HO4UmiFVHlSl2wV2az4RdgBzYOpfvv2SqBahfnHmfslZq2SKNYhU+UwS5TsTD
 PDkzyvurmdotqWBhtFnIxJn7ECY7uDw+uG7I9bLtk3BYw/jU8nFCScorx4K67SqxTdTlABWk8H4
 CVNl3ihP16LiCZJyghg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270034

On RB3 the SLPI firmware always programs the onboard ICM-42688 IMU to
run from its CLKIN pin. Without a clock there the IMU initialises but
never produces samples, and the firmware can't enable any GCC general
purpose clock itself, so the clock has to come from the application
processor.

Let the PAS driver keep a clock described in an imu subnode of the SLPI
running while the SLPI runs, routing it out through the pin states of
that subnode, and use it on RB3 to feed the 32 kHz sleep clock from
gcc_gp1 to GPIO78.

The IMU pin carrying CLKIN is shared with INT2, and switch 6 of the
board DIP switch (IMU_EXT_CLK_TOGGLE) connects it either to GPIO118 (the
default) or to GPIO78. The IMU only produces samples with the switch set
to GPIO78. With the navigation mezzanine the onboard IMU is disabled
through switch 5 (ONBOARD_SENSORS_DISCONNECT); the IMU on the mezzanine
is handled by the Linux driver and doesn't need the clock.

Enabling gcc_gp1 from the sleep clock takes up to ~210 us, longer than
the 200 us branch timeout, hence patch 1. Xilin's series [1] also
reworks this timeout, scaling it to 3 cycles of the branch clock, but
for gcc_gp1 that keeps the 200 us floor while the enable takes about 7
cycles.

The series depends on Xilin's clk_rcg2_calc_mnd() fix [1], without which
gcc_gp1 can't be set to 32764 Hz. Sensors on RB3 also need the SLPI
fastrpc fix [2] at runtime.

[1] https://lore.kernel.org/r/20260406-clk-qcom-gpclk-fixes-v1-0-7a14fe64552d@radxa.com
[2] https://lore.kernel.org/r/20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (5):
      clk: qcom: branch: Increase the halt check timeout
      dt-bindings: remoteproc: qcom,adsp: Describe the SDM845 SLPI IMU clock
      remoteproc: qcom_q6v5_pas: Enable the SLPI IMU clock
      arm64: dts: qcom: sdm845-db845c: Feed the IMU CLKIN from GP1
      arm64: dts: qcom: sdm845-db845c-navigation-mezzanine: Describe the IMU

 .../devicetree/bindings/remoteproc/qcom,adsp.yaml  |  26 ++++
 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   |  33 +++++
 arch/arm64/boot/dts/qcom/sdm845-db845c.dts         |  27 ++++
 drivers/clk/qcom/clk-branch.c                      |   2 +-
 drivers/remoteproc/qcom_q6v5_pas.c                 | 156 ++++++++++++++++++++-
 5 files changed, 242 insertions(+), 2 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-sdm845-imu-clk-6ab8eb1972e0
prerequisite-patch-id: 71756488079cbf3a46e2a7b224140deb63ef1949

Best regards,
--  
With best wishes
Dmitry

