Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309619;
	b=vuLLRjkICLt9b5Bs9Q6q6YnKrk8yS9WlGyYwjqOXjoNMWjIw07971jGzGmlyyUuqr5W6
	 YKrPvMsyfuDtd4do7i2LwJrydnJRVlQtnQ/W8nrtvHF015AJWqZ+pzTHxmJViRglm1Ni9
	 9HJm4SK8nNR+T7b2LzFs5411wn0PUZrqSOCZBMMxwv43tkvEe/yFtDG/FebV3Lqzz/2RM
	 WwyiG3Fln+uL7WscCJeRK0CG1VCOzxd7XjsENj2Uu+0MJHLZlj9uxBF7kY82EOuZbPRfx
	 DcZHAB3xyXw5nmdL8wQtvE2PeMzHPfTJb4BmCEypVf0goxK8sF6h0tL1oqjsE7H2VzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KnnG26L/+GDmTnXhdXcC/9iOiD9cbUWaU49YCeTmuoI=;
	b=mp9TmooqmB5SyZRmy4n3E/Pv36zTPrIF8RaC7v5DNkbArwJFiiSBAzUG3XZYdx+HO3b5
	 EuVSLoeOJ0PgN/sHKq2lDd7vuZ9iS0kYoF8SRuzH4pJBaHQr/NzSfMDxmjMam7n00FVxK
	 Aq8UELpHjwzN9xftbmEILAWGpux5Fdsi79h7wmaoX++RGkZrPC00AClYre+1k508Q+9h/
	 V+2X1uhM+YH3DJesVIwmjAntxWVhcabvpBc59U6k/+ASkpm2M7jOXgLuZ4mVr2NTHST7l
	 GTY+9lmO+TJNTt1ctOCbjJwIXs4xLjqRSbsWGgk0wS/jVSGxaifJ6M2+1hbW27IvWOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTb2KmHA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SGCcjjrT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDFD606A330
	for <linux-remoteproc@vger.kernel.org>; Thu,  3 Dec 2026 14:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDFD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTb2KmHA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SGCcjjrT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EXuol3749900
	for <linux-remoteproc@vger.kernel.org>; Thu, 3 Dec 2026 14:53:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KnnG26L/+GDmTnXhdXcC/9
	iOiD9cbUWaU49YCeTmuoI=; b=JTb2KmHA0MlRmmbg+dEmu3Qn4Chvgn54LovchA
	VwXY7UF1n82Bw+oPraUYwxiCdoNuoUL8k84nGtuUNw3oHtxzGVcutxHokefg8GKO
	KelbpXGXrq9JAk7OBNQtSqTrhbt/6R6DEnAovvv6LH3l2U/y1mtkQ8fuVmA26Dlp
	xTl4H8d6TQ2ihW8IlE5Kk1Gb291RpLezLmOd8FD/Nyi8uEcXG9fXdH8k/Gxs0sN+
	VcVIvnw8LRG6IPMlr2Cg7HX1wjTgCpS7L9qYL8e5b3MGWOaqsMJ+dokZezSvRlHJ
	jRYyp5vTIKjaPuOF9/87wlWrRHFZuAxTa/FPIFzdyXt+4xbw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq0p2k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 14:53:37 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f022026e60so11681755ad.0
        for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 06:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309617; x=1796914417; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KnnG26L/+GDmTnXhdXcC/9iOiD9cbUWaU49YCeTmuoI=;
        b=SGCcjjrTniR17EInAObrR8NxwZEG2y1W2FK5QfltIMeVxulQOn6VoTuOal413zb7ZR
         CPwtS5Q/YfuRex9Hd3raOwZdfoeeXtdR/CM9+lDc8yiYQpcIUMMqgPh7t26rRFhH8NQ6
         q0oSKrAu6KFh3GehnudZ3NqwaxDiyDTHaVdj28xpE3nvZsXJ7ro/aGWr+CqeTuFuWgqj
         BhX3y26DKRXAhpoDRWI/hF31K6ftLdPFFit3B+KJ9FA2IdPMxYwSU3tNaytKw1EK+cjW
         deTCOMIYH0IZKnthcbjoxAcVGDgtk/G9U8i7FMUEAj/38XETSRh+0+e7wom4uaCVzfL1
         VZqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309617; x=1796914417;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KnnG26L/+GDmTnXhdXcC/9iOiD9cbUWaU49YCeTmuoI=;
        b=y+p66bX3WkG77zG9yA9kJqsxW/W/Re3riXjT2fEYxPlXBc8q60UdjHAyaEZAHWpg8R
         K6trUbAGJlKxX01mpWa7fODbz+Cqt+MijjwHieWdDdvL5LHffhgCODy5bUTygjyYWKzI
         nVbl+/O1JLY9LNuiqZHuKPq0EEhV1z8P8pj6Xs8dgmQ/v00bJLY1liAOIy3ydOYChn9K
         s1guoysY6nsMISEVSSqzLK+P66o0VO/uZBnKp4xYVvCbeutvQZLCDKTVTbi4WzptmywE
         qzfUc1HJGU7bOV5d2LeBg09AoPXqI9QeWsuqhR5eJE3MFGnCVfz4+8Se10nk6dh7fTPY
         3zSw==
X-Forwarded-Encrypted: i=1; AL+hErE5sagJjYz+MTypkW79W38A+CsfZ8YkRnw50Kejzacv/a+XnGlKzj0CCdI9EfzlgRED2x/Lz11eVGXubNXFZApV@vger.kernel.org
X-Gm-Message-State: APuU4Z+FeVfrm++ydVo+rHvr+L1A2RYhhyVWIwCO3WEwEhoHqrzjARom
	vIaEJRWl02ftIMnewXJN5IKV0xRv4Psy5Od1UjRsVTGpGOyy30x9XVdSCm4hsKsIOUjxe2cmJe5
	dYu97vcIF7iMi/i1o94nmf5V6/yQxHEfZJiX4oFAgUyaICSvmeaStIh1JKvrjVLC43iXaJd/O
X-Gm-Gg: AZFdTZesm5Zzp7Z2GS+PyTc4GR6Kaify6TvWVizHjZdrgpmu1OoFcpwosP5fij/7K1u
	FURcukQ0991/+2dFXWefLUmdag8uJ3pSHpZZxHe9J1tvBosrVFPqNN2iE5hnM1dLjO3zfGw26da
	7UX/UBwEY9plZr/CjjUmhRcvJYN2jYK3KWybV/RBEWqOB1XJal/cSuQChmXL8U2zSA1kx6S9src
	5A8OB/RUZ8WBJF54SAMF52LbzW6mZv1ahxWGu3gWNpk2xgi7ccSfs3Y2yRrUExBst961+WxUszD
	udTlGyy8zu0wdsTNW3uC9fcPA1VKeb3amZQ+/tx0WQtXC2p+x9wrb0mmD7xMLtkeiCXx3qpzZ6g
	sg+qcmqWZax9g4wltwR7taOdT2jGkZSW4xrbimsM+Mk4jhRjK/k2ghK23SVPAy0XtSgWNQok57l
	UU2RTNdt62Pw==
X-Received: by 2002:a17:903:22c3:b0:2e9:569a:214d with SMTP id d9443c01a7336-2f19711402fmr17524385ad.43.1796309616432;
        Thu, 03 Dec 2026 06:53:36 -0800 (PST)
X-Received: by 2002:a17:903:22c3:b0:2e9:569a:214d with SMTP id d9443c01a7336-2f19711402fmr17524165ad.43.1796309615929;
        Thu, 03 Dec 2026 06:53:35 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm172307395ad.14.2026.12.03.06.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:53:35 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Date: Thu, 03 Dec 2026 20:23:23 +0530
Message-Id: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGOCEWsC/42NTQ6CMBCFr0JmbYkziKgr72FIUzqjNEGKLRIN4
 e5W4gHcvOR7eT8zRAlOIpyyGYJMLjrfJ6BNBrY1/U2U48RAW9ojYqF6H1hHb+2gpSPNo/7lGpI
 DFchimh2k+hDk6l7r9KVO3Lo4+vBenyb8un+MTqhQkamMKUs+VsxnH2P+eJrO+vs9TwL1siwfF
 ++W38cAAAA=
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfXzdaq9M7KrXZu
 CZwjS4VsyGP4pQR2qmovzLCnuC+pJSTtnxbjooNjT3nx3wGhi6qS3AEFaCWkPDOb0L3+R1mUrui
 H56dofi2eRTnzHQG086AdHLzjv004NU=
X-Proofpoint-ORIG-GUID: w_tb2qd7rlGu2saMJ8dKfzxQXQlx45tE
X-Proofpoint-GUID: w_tb2qd7rlGu2saMJ8dKfzxQXQlx45tE
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b118271 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dGrySytep3mQsOnFAcYA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX3/4jKfG1YMvT
 D6c4ptc3LZlslF90bsMRzU9QW1jm7iMi8KGuEW1njZISWTr4Bu/yHAVmAgh7G7YmWGj6JPX39vv
 9qPApj84njCTthiZcSqw6FITnKAhLQ9AC16dmTHZCMele7dSIx60VeNdeBADvEl0b9us9EoohJM
 hrgFYKRds9AzRD5jIMh2LpwMKEAEmfcBecDQW9UUcuLMPIGuV+KbNFD24/KhBIg0cBhmMTFH0rQ
 AyU+DdDcRqksOzi+wLkQJ0PP9en2LHWe+598uWc0MYGjUfueTAMRjcck92CyVYSdi5rO08i3kUR
 Z6WzR1DsUz1QMgymt+uQV7F0HP6TBieFq7T8ocH1wWFQ/Qwqd2l/I45sfAuVJurpbx1It51MEtF
 ZbLxX0FVvJp6IJ6xb525c+ClUVauTQ5j2P7Yo3BMwfhjbyRU9sOE1+2C9nF3ALxGaTq0K/xNIJM
 x2fujHqIkaRUIdSVt7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030059

Nord boards currently boot Linux under a hypervisor that manages the
IOMMU streams of the remote processor firmware. When Linux boots
directly at EL2 without the hypervisor, it owns the SMMU and must
describe the remoteproc firmware streams itself.

Add nord-embedded-el2.dtso and use it to build nord-ride-embedded-el2.dtb
and nord-rrd-el2.dtb. The overlay describes the firmware streams of
ADSP0/1/2, CDSP0-3 and SoCCP.

Patch 1 adds the overlay and DTB build targets. 
Patch 2 adds ADSP1/ADSP2 mappings. 

Dependencies :

- Nord SoCCP binding and driver support [1], and SoCCP DTS support [2].
- SoCCP EL2 binding and driver changes [3], which allow two IOMMU
  entries and map the firmware carveout privileged-only.
- Shawn Guo's eight-patch ADSP cluster binding and driver series [4],
  providing the ADSP1/ADSP2 compatibles and coupled boot/stop support.
- The FastRPC binding update permitting the adsp1 and adsp2 labels [5].
- All three ADSP1/ADSP2 DTS patches [6], which define remoteproc_adsp1
  and remoteproc_adsp2 and enable them on RRD and Ride-Embedded.

[1] https://lore.kernel.org/all/20261014-soccp_driver_dtbinding-v2-0-09d9c1378e9e@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261112-nord-soccp-dt-v4-0-af6e44e9f397@oss.qualcomm.com/
[3] https://lore.kernel.org/all/20261113-nord_embedded_el2-v1-0-48f717e97066@oss.qualcomm.com/
[4] https://lore.kernel.org/r/20261201070137.360878-2-shengchao.guo@oss.qualcomm.com
    https://lore.kernel.org/r/20261201070137.360878-9-shengchao.guo@oss.qualcomm.com
[5] https://lore.kernel.org/r/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com
[6] https://lore.kernel.org/r/20261201091727.415871-2-shengchao.guo@oss.qualcomm.com
    https://lore.kernel.org/r/20261201091727.415871-3-shengchao.guo@oss.qualcomm.com
    https://lore.kernel.org/r/20261201091727.415871-4-shengchao.guo@oss.qualcomm.com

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

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

Changes in v2:
- Add ADSP1/ADSP2 SMMU mappings along with other remoteprocs.
- Document and apply the ADSP cluster, FastRPC and DTS prerequisites.
- Collect Konrad Dybcio's Reviewed-by tag for patch 1.
- Link to v1: https://lore.kernel.org/r/20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com

---
Anurag Pateriya (2):
      arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings
      arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings to EL2 overlay

 arch/arm64/boot/dts/qcom/Makefile               |  8 +++++
 arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 40 +++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
---
base-commit: d79881de56f29eb605b879511981fb0965d40695
change-id: 20261113-nord_soccp_el2_dt_change-b2e8231deab4

Best regards,
-- 
Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

