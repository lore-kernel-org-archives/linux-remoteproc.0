Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309622;
	b=P+wM2Vhb8mxOjhM7SLTvJLUws7yY/lMQ5CHOhjwiUtgiXvSWB+T+1Iw6UinuOwshbPho
	 /yI8DuxhxqgsytTRCakZHi+7Ka/I2GYU3ZoFzcN/46tBzAy00ECrlaLK8DWSna3hUG13c
	 zb5tH34dIsiZCwj9lXKlCjt0WF3Bwi5/edxZ5CX+P8rAHg2OUZWx4JAzc4/0alsZqdQun
	 lx4zdVa/WQsdRsLrywO1KWKqN3RJzuivJShyjs8UyIymHio7avJPHijdUxCf82VtlPTqB
	 fM/YG/eFWJxpP9QLoRJ3BTGf/b4N+GyrS2iAiv1Kg9zfzme75NKvZ2J2OcEB8PgnRaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309622;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=;
	b=jwHe2GfTCZmXrPr19hkz8HLz2t4+jDtwrLHxVij+ewnccpac8y5vmCZ2k9GOAEqGsxCJ
	 P4CVvscc9XGzEx1Xc6GrM8w/USrBV+HQ7ofmtwLpBOn0gCWZ1poQ90Pz1+kFjWDpM7J9c
	 /kGBPeRGjnA8iCpr1hmIB4rTTKF8Ntg4Aw9lgfk0DgjIyGoiBmhmuTLp+pOdmowxyaJB5
	 /rtks0K1mb3caSTYAQfa21nRxEgl1SATeq51MAoU9Wx3h9l8an5i9G9hF9WTeUam45MIK
	 1GUmMS9yvOINjz8DIgSuslbb8dSURNfF1EYOFqgT93a4F2xSXKUBBz6CMoeEu8Y1ozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R93vYlHL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VUUgUl1e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80509606A33A
	for <linux-remoteproc@vger.kernel.org>; Thu,  3 Dec 2026 14:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80509606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R93vYlHL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VUUgUl1e
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EY5U8362717
	for <linux-remoteproc@vger.kernel.org>; Thu, 3 Dec 2026 14:53:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=; b=R93vYlHLQfijDJ/n
	F6vBWCgSOgWCjG7em5yPuuiIZxRx0Kn7YKB+USaenmzoTJBDFIJm3ijsujEraly1
	bAzNx1i4BUiEkGasxOY8kcE/CTNGymyV0XuqRml1o9o31IHMzDXkkFbBn6EZQzy7
	zoDg0O8llstfq/K9fUMU0nkNGHrf0+ukuDnc6aA1QfSHuWmo0sY2XAO2VIYsMAdR
	xe6X+s7ylWJI4ob60BIDJEDSSWY+GqEagPJPcNqN5RY7nPS12fuhGhcL1i2QeseC
	ixZpRjYzKow2gtaiQAmwUFVu8h7NEnskuAMniUa/nrOVfYe5dBMYhxoatl0Tixd5
	P8vLPA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395j34m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 14:53:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f09a37f41dso114574865ad.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 06:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309621; x=1796914421; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=;
        b=VUUgUl1exI7W4SJgdiQUIy/xnHIkaNF2f2Su7PaTdySSXyJMiACpvA3wEYxeBz38fI
         nvIjUBphH1G47Bydls8eQXmI0vQfNe1DM+TtrJFhW3DZBoZ9EtbaM21aedh6IXiOR8tF
         1NgRb/r3p2PI+sjigp1dflg7o+NYh+u3goPi5I2NWgp15F5x1WIfvlvqUbGEsZ7Mjewg
         1eRDhiyMKZaz3vGGjzdjk6LGtLAlGRgGcnhzzkcine+8aRB1DsdB/mxtzhD3NPlfs5UT
         JJIVA34WcWoi+b8yNv7rxIipju5XLLnVkI2rRXGimGLIyXjBPZKy3U9d7eDtpf3mYtVi
         RE9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309621; x=1796914421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=;
        b=cYgx7gvh5zVCeXDs2FW8LZIcpx3RAiPkHkhuAakF7sVyUBwy9FDg+8yspEF2fytX/v
         oixbJ3/0V0+cs5KZNgyNg+6mOiDJSbfMkDKjk4vUSTJPVVQxz6LehBrGnIZI2fTOFC3e
         Kk+1U8cvnHcGleheJQhjVFUYeQRfR30hZ9zhBd5JuefQEVPqBF4TdyubTyTnl5NalKcZ
         Apwb8skKDTcncTKKgF9x023dDV+y7EdfTFTuQ1zm4wx4k/LnR2EMhjb6Okww7TKtVBkG
         L4BgbbgOGqo/wtOr1rf4/J6Dho3GhTRLaqFX8fyLcH99ScpB3v+0156GW7Qm8Kr+lO02
         i2LQ==
X-Forwarded-Encrypted: i=1; AL+hErFVuTKN7zh/qIeQp1Ael9bwcRECCemWPIuPz2sK1ebLxIFiyaXKeLNa86J64MDhQyRgEc0jfxGJKBrTz6YOowEN@vger.kernel.org
X-Gm-Message-State: APuU4Z/e12xfcCIrY7QImkEkDbDK6zEMphJKpiBdJyKqrmP3JBTjYKya
	W0w8h3DMCJJP/+Vieux5seFmHnHned0az9dQQjqXgWpeluBMUoyCXSNFAfiu0lIW2Dfkg5Ccx3/
	lmgxCdH2NDW70uQ2vLst8w53kEjYbJy9RdausVI9UQdLec9xkyPqG+AW9z0G1B2QImFQd16y8
X-Gm-Gg: AZFdTZf7XCT/m3AbH/IBSKWt3AGmtiMNb0A2aVMiUtmfpjM22XoC9wv9oA7QWKZPv/Q
	Fdz6u1AwHTLhGIHivTYRk6ig4SQPdByA492gquZW246mIWZwjdLQhhjLN+Y8Vv7LXqJIRoblbei
	HWiCArd9NBFJVH7JvhsnmOsty+156UDmvLpPxp2FrRWas0Bjc9slWPG97WqtXmmpe3KbMgQMM8D
	QpY6VnLGXIt5kxofxdVdHXcIZnFyljige3Cwl7Feb6w/0T195GGyCxmkHPbjO5fsYVMvwcz9Geo
	ipmBKbT3XsCcxoaE/ROHUeTZ47Q99J+qpktNcAnlGNpegTp+47ntcdggXbg1zPfElQdqIBlulBh
	/4SgyqGZ5ZEpWWZfERE3+Jp7x4a/SPvTEs8TZijJ8euoALeUvv2KZTUZXVznQFpjHp8J/PDBAOV
	c4t/6X5Q6ueg==
X-Received: by 2002:a17:903:1b4d:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f03f212c77mr490642815ad.37.1796309621011;
        Thu, 03 Dec 2026 06:53:41 -0800 (PST)
X-Received: by 2002:a17:903:1b4d:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f03f212c77mr490642435ad.37.1796309620436;
        Thu, 03 Dec 2026 06:53:40 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm172307395ad.14.2026.12.03.06.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:53:40 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 20:23:24 +0530
Subject: [PATCH v2 1/2] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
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
Message-Id: <20261203-nord_soccp_el2_dt_change-v2-1-93a7dfcae3e0@oss.qualcomm.com>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b118275 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Z1WY6L4yYhw8-TYN-yMA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfXyRnRBEtesWv4
 eB+XiK8S4TujksYd2cmekboU5H9hN7zI16CNFYr+ufCjFioet8TuupxWi+ZjQiHyI7rumeT3sRj
 MHRAoDBzUr2bl6nuG31UUSJANKvE8Fg0aodaXwq2jQzv/KgMKX7iZMi3D4kB1qmHDlPz1AnLN8U
 yp+EsTRoZyqk07u2qlxvxHfwxjVNlBNTDX5fmJ5OeGcjEW7KF1vEc6Wr1VJm3rr8Tn90qeD++zr
 A2BLrpJH4yan1dTjiQFWDW2Ugma0Na2JID9M8UZidYy4raojVQ0Ju7P9eyhRsgJygyqTF7381bP
 iRDAH1jnxpjtLqYTGfnNq3C8aAK3v+nkZoqqPRUq9Z4fctShbHsC3DOQncBUjk/oMBIMyt37pQk
 QhuIEDhgQ4RqNVzJZsdnVyGcbFMwpJgJBe60TS406GVS8eN/OobYsJ7Wsg/kICpJ05gzv7+Bm3y
 5iUf66dd8qa69vHpXYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfXxbjdghDZ8Utu
 MWJzIWgV6V8phb8FT08yxS1qtTmoQQXJX/Gwx9uQp9sadPQ/RinNT6E6JEXQtcNYSHN1o27AIUP
 6KQuIW9rlGkGb1kPINvlc/Cl6DfeSNI=
X-Proofpoint-ORIG-GUID: ukwU_CRoCFioqxzWClzAYFtUfLxmALEx
X-Proofpoint-GUID: ukwU_CRoCFioqxzWClzAYFtUfLxmALEx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030059

Nord boards currently boot Linux under a hypervisor that manages the
IOMMU streams of the remote processor firmware. When Linux boots
directly at EL2 without the hypervisor, it owns the SMMU and must
describe the remoteproc firmware streams itself.

Add nord-embedded-el2.dtso carrying the iommus of the ADSP, CDSPs
and SoCCP, and apply it to nord-ride-embedded and nord-rrd to build
the -el2.dtb variants.

The base DTBs are unchanged, so the existing hypervisor boot flow
is unaffected.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile               |  8 +++++++
 arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 32 +++++++++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d..efd25483adcf 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -197,7 +197,15 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-sony-xperia-yoshino-poplar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-xiaomi-sagit.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded.dtb
+
+nord-ride-embedded-el2-dtbs	:= nord-ride-embedded.dtb nord-embedded-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd.dtb
+
+nord-rrd-el2-dtbs	:= nord-rrd.dtb nord-embedded-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk.dtb
 
 purwa-iot-evk-edp-dtbs	:= purwa-iot-evk.dtb purwa-iot-evk-edp.dtbo
diff --git a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
new file mode 100644
index 000000000000..50c5057f6683
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
@@ -0,0 +1,32 @@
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
+&remoteproc_soccp {
+	iommus = <&apps_smmu_0 0x1960 0x5>,
+		 <&apps_smmu_0 0x1966 0x0>;
+};

-- 
2.43.0

