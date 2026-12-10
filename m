Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905167;
	b=maNKY4o/2LjtVmZLWEKSUJ4YASs/XCy8c1A8HqYGjl20+xaPSemRlLQ3vWjXVpeKzFa/
	 0w1VUwV5kFt2tYg7kenwVJU3UJocHYOct3BbLng5qjvq0pn0JgueRH+bQN053NPjKTxzm
	 UAdJTUww2ek1yNRCU+aPNcHNqiLM0fYaYiPSBI4CATxGiUaWkZU7FXX3QYVmLlz3NTwfl
	 R1WaJuSI4wk/GvIRWT85OhC/D6e3UG8+vi484Pr9rYSLkp4vryPa6gWy6LdpP9VSOHzls
	 ql81EePs+t8v+oFkpY33MohLjcyHOQi8mjq7rgfe+9G/gdEC4m4q73o3Zde0d6LG6FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BUpLxZ5GvQ1o5ZTilYCarBR7czQ6h6jDMSZO1bIQ0cg=;
	b=adzTpYDETB085h7EZge/HoQVAJPPszWCvr/9R0LTnPNXdYqtdXORMdbbuMQytRIJNQOC
	 h3D5E70KOnMr0hHKhi7bggTX4JEZCRIt0EXiv9ugkWunJWHqSHrwP80gTZOKacKg4DpkC
	 DG1fkSmbTNY8ig5y9e8Y8Wl+qXSgUPp7jYu4ane7oBSjLl+fYLzeQZjmvc8ZVdI2nmg//
	 LcNEQlCzk2MccR3vQHeniNjIbUKhW6/ZVUuGjEHpLBVnsIwC83ylgMct6QhbDr82j262T
	 AO33CzK5AbdPiaU52cEfLcPp67gmYVbHwi2Xyny/fXkbBKz5Dcp3tHi2AvtRWpdNQAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gPwamXfP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QKLCTYjY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A023606A336
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 12:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A023606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gPwamXfP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QKLCTYjY
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7Rh7t3135531
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 12:19:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=BUpLxZ5GvQ1o5ZTilYCarB
	R7czQ6h6jDMSZO1bIQ0cg=; b=gPwamXfPynWaQ+P4lhXDnnC5TB0UF4estgM0nl
	y1sONEK9ZzRrQJi2F8NqsIj3Me+0iKx2SdetFwqm+0X0lFpgkJxrmLN13M8Oyj4e
	l7masBoXY1qVPZxc+ywx0qGhzmUUH7BjO6o/pwWS1ifS31T7GP3sfM6h41Phu5ro
	AuMbR34nTvCxkRA6lr1e2C2NhCFAaSwuBKl5kppghfml67+BoxWf3fiZ+w6D1+QB
	m+zNNfBdtMIY5kQF8BUgFbwzaJ19B51Er5uyK/ceijqHyRcR/03ID+LxciElb9mF
	oupYwzvOHMDLI04d3JHcS6jNtm4UklFki7R1tfK2zCbIB/Qg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb5243aj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 12:19:26 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f022026e60so9803025ad.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 04:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905165; x=1797509965; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BUpLxZ5GvQ1o5ZTilYCarBR7czQ6h6jDMSZO1bIQ0cg=;
        b=QKLCTYjY0RrNpwowq/9G6hoJcUcnWRVvIHJ9cofhbtXV9o2nsc13FQTM8ElIPxPfXg
         T+vma5mNwUy7MrXWzcxF6BBivWdiZ1srFZoKOVnjrgSvuKxPYrchCLtlmdUg57oNctmN
         JDyIJi1O2xSKd27/9PkJkk2rhlKVL1MVGURZFGB0HwCD+r3lDD2Am1WHtEHsYaFRz7qD
         szmbTDLimtYQhWAjXc0DblkDI178hFFU6cQMnSrvsafP+ycho5Wr5QQ7cgpR9pWZC/Gz
         F47uAyhd03INbJyxQLNFMXmHIdut6DS9dCJJnlYs8b4sZSbaH8RxayIPHuxR7H1Ak9Go
         YACQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905165; x=1797509965;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BUpLxZ5GvQ1o5ZTilYCarBR7czQ6h6jDMSZO1bIQ0cg=;
        b=hvJ8oWBZw3DgDWDwx9AhRDF0xCVQwfWE8oACv7UeWQIWzkm3wIS93BoCaMxo3NSkFx
         VCRlhahYqTJol3NeQ8V2+V/jIGvnRxI2nrq3W2yakrUizs0WfyqCM1d1lMhPkOg/nBDw
         u7DwxEC3iQdzAN9APuybUgc5bPiLM7QlBJsgOCixmV8SKWaJQn6HIdYcGJCKbj/dRk3O
         HPgVMZZsnu+fdBC0me3WYQ7sy/pn8PJBamrEEdhZMUqgVTwWXPl3aE6LCJy3h9qL2MqR
         fpdEL1BV/f8Xm/vvK/0I6XSi+78wrccOTgLsUVrs06u0DBWRDjmhwPmPboOrmk8T3nsZ
         NmQQ==
X-Forwarded-Encrypted: i=1; AL+hErF5KVgo2l3JjTmUceWMSx3OaaXy/Hxqvg43Nzu/hKQK7o0gQcPJTPQTNeWrZUsyrAzqL4BTRO8I9RWzDoMNterU@vger.kernel.org
X-Gm-Message-State: AB4q+uFhQEbw+cIsn8ziBmDqVj5c1DJWijLw13pC2qjOIWOfoxDucDYs
	b/WJgpFv+OCPyzr9nNnh5GgAneZ5gEZ4sdF+zonPAc24KzoLz61UEV2+SLcaNv9dadzuatwB4Ok
	06Ov81f1YGRjVA/actW+1CS/TzwKOyR3VE+h3Sszw+5zKqSH7q6cN5uI01DEcRROiOHA36xHi
X-Gm-Gg: AZFdTZf8i0tEhGpz6QXB6451G3So41WgJyWOYT5N9XWDeSf2s6tJPVkcJZoYCjklHur
	V5MS7H8E6tbDNfU8yAE9WgvJMq+zHgLq/m2SEJBx5kHu5O2eEu2YIU9HvFOt1GTcN115l+cbS2R
	7nV+hB74QArP8y2sHWN+uXPlcsELLikXM1/vI8xkEGK2rDIlw4v28w11LcphtqrHBjtJlF03ecu
	EcQYTHMNgFYbbmWym/XeJNwyVHT8CEbasCQMzRScaWKMq0tNwQma5ltw1qsMMw7B20IAWB2FPOY
	WjTVbXaIozK7TKO/REaXcC1Z7S6xgmzbZ0b8rOuBEoPn48AGhAcZ6C+7ugf5gZH8tVR2rTX0KDf
	10um3PDvgaJpT2GojEh8srL+wa1MevrA9mHfKeTYfS2yNoif1t53bFKVhOgcAeyTQoJoE2KBEXO
	Hx/gChusM32A==
X-Received: by 2002:a17:903:2acb:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f457390430mr18310405ad.42.1796905164982;
        Thu, 10 Dec 2026 04:19:24 -0800 (PST)
X-Received: by 2002:a17:903:2acb:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f457390430mr18310175ad.42.1796905164558;
        Thu, 10 Dec 2026 04:19:24 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5f2bsm38908365ad.39.2026.12.10.04.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:19:24 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:49:13 +0530
Subject: [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc
 SMMU mappings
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
Message-Id: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMCYGmsC/43NQQrCMBAF0KtI1qYkE2utK+8hEtJkagNtU5Mal
 NK7mxbBjYibgT/8eTORgN5iIMfNRDxGG6zrUxDbDdGN6q9IrUmZAIM951zQ3nkjg9N6kNiCNKN
 89yrAAwhuUFU7ks4Hj7V9rPT5knJjw+j8c/0U+bL9A42ccgqqUCrPTVkYc3IhZLe7arXruiwNs
 tgRPh6wXx5QRkuhClNrhQLZF2+e5xcHhIWNFwEAAA==
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: 6x5JgG4pe24QxLOZjAWb3R0yeTCku0x2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX+70BLuWlvZJA
 AU5b0P/TrSU4Ln/d7MEMa5thuS2C6UFxq3ooITPJsuyypdhQh+Ghf2IK1RLQV51nUEJ7N4V6Gam
 8LXeUsT5/xBUi1cyzH8GIrZVJP+sPCukIg1hBNODzIJkanB2gDnxJv2EK7HYrgnVC9cYrb0XXnC
 GDSWn/wIlBokGHzlWknHwQwSBn3W4mXmfVISirJQZe/q660l2yOp8pjOiqc9T/vHN9PhGhAS4dT
 JjTk2QNRsGQzRyQ62fZ9WcVmFWJVJoMs8CoCLl/WwxSjhV+lTf4kSpZ2HeT1UYCzLdq7HjNblJf
 KDxXHtFefy+N5NBD+AFbeDDTXDASUcnxgfpw1h4kqbj3QRGefIbUgsI2mW7oY0RGZ+wVRlRdPlP
 c5UrZpMUPJzQMY3+I5qWFvrMirI9TGiEFbZk8T90QrcbXcUuIgyg1LwD3+LLIgshi8uDvPaahWk
 3T0liJ7iNdvz3ehEQDg==
X-Proofpoint-ORIG-GUID: 6x5JgG4pe24QxLOZjAWb3R0yeTCku0x2
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a98ce cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8mfx-WLFWPK1q8g5jDQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX5YN0R2KuzwOA
 5hP5OWzpD8A3ks0YqCzhaSumHR26lAZuwRDxMq5npaMUFiHobfVh5ER3crV1gQGrV8fvgMkalrp
 Ninm0e9GcYCuuVcJXyU159l/GnJmJDE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100048

Nord boards currently boot Linux under a hypervisor that manages the
IOMMU streams of the remote processor firmware. When Linux boots
directly at EL2 without the hypervisor, it owns the SMMU and must
describe the remoteproc firmware streams itself.

Add nord-el2.dtso carrying the iommus of the ADSP, and CDSPs
and apply it to nord-ride-embedded and nord-rrd to build
the -el2.dtb variants.

The base DTBs are unchanged, so the existing hypervisor boot flow
is unaffected.

Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

Changes in v3:
- Rename nord-embedded-el2.dtso to nord-el2.dtso, as the overlay only
  describes nord.dtsi nodes and is not specific to embedded boards;
  consistent with lemans-el2.dtso.
- Drop the SoCCP mapping; to be sent as a follow-up once the SoCCP
  driver changes are accepted.
- Drop the ADSP1/ADSP2 mappings (patch 2); to be sent as a follow-up
  once the ADSP cluster driver changes are accepted.
- Drop the dependencies on the unmerged SoCCP and ADSP1/2 series.
- Drop Konrad Dybcio's Reviewed-by since the patch changed (rename and
  content).
- Rebase on linux-next 20261209.
- Link to v2: https://lore.kernel.org/r/20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com

Changes in v2:
- Add ADSP1/ADSP2 SMMU mappings along with other remoteprocs.
- Document and apply the ADSP cluster, FastRPC and DTS prerequisites.
- Collect Konrad Dybcio's Reviewed-by tag for patch 1.
- Link to v1: https://lore.kernel.org/r/20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/Makefile      |  8 ++++++++
 arch/arm64/boot/dts/qcom/nord-el2.dtso | 28 ++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..f433f5966a1e 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -209,7 +209,15 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-sony-xperia-yoshino-poplar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-xiaomi-sagit.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded.dtb
+
+nord-ride-embedded-el2-dtbs	:= nord-ride-embedded.dtb nord-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd.dtb
+
+nord-rrd-el2-dtbs	:= nord-rrd.dtb nord-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk.dtb
 
 purwa-iot-evk-edp-dtbs	:= purwa-iot-evk.dtb purwa-iot-evk-edp.dtbo
diff --git a/arch/arm64/boot/dts/qcom/nord-el2.dtso b/arch/arm64/boot/dts/qcom/nord-el2.dtso
new file mode 100644
index 000000000000..2bd816ef8703
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-el2.dtso
@@ -0,0 +1,28 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&remoteproc_adsp {
+	iommus = <&apps_smmu_0 0x09e0 0x0>;
+};
+
+&remoteproc_cdsp0 {
+	iommus = <&apps_smmu_2 0x0360 0x0>;
+};
+
+&remoteproc_cdsp1 {
+	iommus = <&apps_smmu_2 0x0760 0x0>;
+};
+
+&remoteproc_cdsp2 {
+	iommus = <&apps_smmu_2 0x0b60 0x0>;
+};
+
+&remoteproc_cdsp3 {
+	iommus = <&apps_smmu_2 0x0f60 0x0>;
+};
+

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261113-nord_soccp_el2_dt_change-b2e8231deab4

Best regards,
-- 
Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

