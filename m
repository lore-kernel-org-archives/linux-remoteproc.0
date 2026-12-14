Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253896;
	b=R2vOsdWtA8IZjQww1VKTUrPuwPplXwlyOvCiPGSe5WLH9aAmqiwIItPeZtgYtYkCuOVB
	 /v40JsfNOyLQnXgxOSGQEwG1TsI1UxKbamO8B5TCpAJLZpK1P3yZIDB8hoCWfgjBJpCnA
	 O9AFCgCNuaBGqvF5ZWyNzwQrk8JG8bnXSe3qo4HAxWeKIwiL5JlW8X6qwwG6qmd/N8rPu
	 wFvIzBfDaEH+ppA+tNJoopif5BfOfCOZfwtiYmbR65rEEmKlCn8bF1gEHSdrITR1DrdMt
	 lmfRyOwaH+QHYkoTDiodWrI2iBneaOKDSqNMdKf2uq9Sk40yhsDDrlubGeFgADx9pPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=er+uubF5AbmHEDO6lKo8t9U9+bMsV+jpj1Uy8WJPlH8=;
	b=tkrGKvk+1KBFs9Sth+tCmPJ73iALqXFgv6SJpI+i0YGHLHVl5prts65Tmfb0Qm+D488H
	 fu/w07VHvlTpnomeDtuTVh2wWpWDEXgvVZZ+Gm8LjCDZstGEFt62r4E5g1wmuHvH9ZpEc
	 dTWew/tJvI9pdDv83V3Zz4PeHoOhWsG4Jif7dFyrOz2CiiJOqEMIS5SsieQqfF31s2+u0
	 ZupsmB+XcH055ffHJRmK3++6v9j5Z5h5q4THl7lWCyFuYW0T1d2gQsOO3F0MeqZeYXSGQ
	 UY8CtCqhkCq+wc+6EM5Dv57QtS7W0NPFUJlhuQQIjuACIv01cVapv3ltO1NTik4060w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWelJ06o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hYL252Lv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EDA606A329
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 13:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18EDA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWelJ06o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hYL252Lv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLAt3927305
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 13:11:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=er+uubF5AbmHEDO6lKo8t9
	U9+bMsV+jpj1Uy8WJPlH8=; b=NWelJ06oVZBTg3dTnIOKSr5DbnzF4sn6Hn0Gmm
	96ryp6NYCiRONvx27jggSS0pVOS7Zx8XqGYmCq7mWaypEuSVcYIYUxyHlIZtLpIV
	Aal9ynrKrmtGzfCHPi8lDJsrcgjzZBD7UeQokeMxP9r4AZfwfAMUeQRG0kXbezJv
	3Cr469Ndf8Fuvpo9+1pC2NQdEOMvVxRXYAfTVAhCDyBg8yn+ARzDT1IMB1colSL9
	Vu0kHFJO6S0pv4D1L9RRaWb1au9pkKBiG369lGnr9c4SnfSX7L8eB4Xq0WePl0y6
	XzUEumQIcVm7CDhg9pZuj6l9PaTlqGrOKqvGREBsbQe3imEw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgket-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 13:11:35 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04580de55so17403925ad.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 05:11:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253894; x=1797858694; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=er+uubF5AbmHEDO6lKo8t9U9+bMsV+jpj1Uy8WJPlH8=;
        b=hYL252LvpbzeB3+/sU2w91dgw+eL1SvQWuNOHVMemBPgDA2NSavYLQ6oBffK4l3OAo
         1EdUD7eg8E1RSkiaS9Pbm4fvPYQYnm30vbG0OkNZ9tInI+fWCQXh9PuCTv1uv9nl5BHA
         i+/1LTx9LCKUi8izTHuXLNBlc8ysP92MeyUB6wFHuW2kPcprkydnicwM+/O9xbyJj/Ti
         LExVbQpg0Uzq2S5sUKMEiA04kKYUu/fm0+GqWXo5/8VUR5boxUe2YKjkrSjmxXBzUa6Z
         vREx/C9Gp3Y0EdGcMgWTpj1VxxHMJwivkfDK2p10qLLJuLPvMB6yFvEPHu3qbXD9xHsC
         WMSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253894; x=1797858694;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=er+uubF5AbmHEDO6lKo8t9U9+bMsV+jpj1Uy8WJPlH8=;
        b=nD6SX4Ew3fMkwwxgElR96S7hyOSxfYFIqB7xIxb9ozTO3hJvW9jNcOsZGtnpFkls/b
         90uMjMO44Gjw7aINluxmtysXJvjkbhVyuEXzEA3jlEJBX4IlAqL6VA0oXhDvwSYhYQ3W
         lP0JLkntLERkSgdngPBBw88B06OJvamgXKC270b5sVT+3b2WkZpqrSdSwskQS72iYZfS
         lvTnN/MjxlqnLy9Fow6HeiDxDVn7bH1ukW2jpFp2MUp0YNL710s8fq7LdRDlMJOuFXC4
         w/tsm9qvQnZgZ4RWEu8oNsXfBGK7PmLrY+2g8/3M1i3624vxDRbUEOwYYqpSlzdGLdDU
         avNw==
X-Forwarded-Encrypted: i=1; AL+hErGA5XjXEqanRP6wotuRZjxlVqoJ7iwSVsrG5JCbS+7LI5I2sHBgVwrUiGqvK91OiavJ+zTk6W4MKwXg9LGDdpF6@vger.kernel.org
X-Gm-Message-State: AB4q+uHL1ji0csB9NhU57de2wtvKBrfhWpZM7whOwDHaXzXQAcRfXGwg
	0YSRejzdV6G1XAvw+HPjRuWIxOKJVH3ZsBJsuKFLzO4OYagvoAhrgDrurt8O0y9jb75GHDGi9oF
	xW6OJ5BhgKj8tWWB0dPTvxRd6MAGgrDr7kq/HbAAXo8aaySvHLzR9JZWxKQUnDzgz9jR5csXPoX
	zi7iCZ
X-Gm-Gg: AZFdTZcZYvh13CKR4yd73tiNMlKzFdHU3RwU7Gtjld0B9OGxwYAsfj3kbg9VYoCbd+w
	cm89dKtHMokNa7Dgsz5Ed5LX6YrHD+sc8g4U0DOsUeq4Sk5qsKPPqnOFuM2N4nNaGUGamSZpG5F
	vTiLSHrOduauJe1xSfHURGrOfGurUulQUrwCPPs1IIEMtCCr2mMovg5Lk5F+yuRPW4jLeRHu0ns
	vZM9FqFK26FqVv+Bi2sLIsCpAmqJ3MumOLBjVTzaH/l7+ZSx8Ii5byYeqacexx3buaAuLoZv0lT
	i7JUiw8FTJ/kmUTMRzneZVnrehY5aKft1uoboBPwNS9RCHUbsiZbc2dcuIbl1jD/ybC9K22K0Sp
	jeqVdmI41e0evq3VTCtqr7bkzoaCwOjfc8nyPfhY/KQuetaLLyIczZR78e0/hHpZgk7pdhvMCKM
	AFRSx1LvNH0fSHsaRnZu23r0NMYqTT7K0ba48yavbQesIB4+DSfAJRWHtc7Gt50Q==
X-Received: by 2002:a17:902:e386:b0:2f0:25ea:8faf with SMTP id d9443c01a7336-2f4a93dfab3mr37768375ad.36.1797253894060;
        Mon, 14 Dec 2026 05:11:34 -0800 (PST)
X-Received: by 2002:a17:902:e386:b0:2f0:25ea:8faf with SMTP id d9443c01a7336-2f4a93dfab3mr37768035ad.36.1797253893499;
        Mon, 14 Dec 2026 05:11:33 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb82e0sm44648095ad.74.2026.12.14.05.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:11:32 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Subject: [PATCH v5 0/4] Add Glymur OOBMSS support
Date: Mon, 14 Dec 2026 18:40:58 +0530
Message-Id: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAOLqH2sC/3XRyW7DIBAG4FexOBeL1UtOfY+qsljGCVUcHLDdR
 lHevWAfGqnOBWnQ8P0w3FGE4CCiQ3FHARYXnb+kQr4VyJzU5QjY2VQjRlhFWsax9xrHeRx9mPD
 xfBvmgFXbCqkkZ402KB0cA/TuZ0U/Prc6zvoLzJSl3HFycfLhtqYuNPetAZSQdi9goZjgtjKm6
 XtjwPJ3H2N5ndXZ+GEo04JyzsKeJCp3JZakmkrBZS+ZtfULif9JlDa7Ek8SM9r2wEhjZfVCEk8
 Sq3YlkSRlBRhprdBE7UiPbYwBrnP6ommbLRogRrV+0aHYXs0Y1gJf05luVLGzk+767y7AGVSEP
 EeKbctsIxSRUoj/SSlH59a84aZDsdSlwMHwdIXHL1VzumotAgAA
X-Change-ID: 20260923-oob-support-glymur-a9945a5328bc
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253889; l=5066;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=dIXD1VTYG8cUJvcoO6ceHGCe0SnCaHxue7k0nGdPMNU=;
 b=vMzKpejjOb2PACsY/LnS75IGj+nZ4G/gEv3cPQ7n0rI2EJ6Sj/W7+03hbUSBqexY0ZlgAS38t
 nqNGPd1usL/Ay+h86ExD4jYf0U0uoOtnIJZ1atJrJx11L9tuPzdgsD9
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-GUID: I9oOaig0t_YUbSC7m-rFQa4GuJckYciq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXzQ2QCm1H8O79
 ewdBtwBpX6SQDlMXLX8q384OAq85n1WCMtWpy6rb7eb3+5/OTrbXej1F9cEAeRL+Z0QbUbSZT/M
 g+LVaCjBbcpWY7IGgBufWp8yPuU3OziDCItywaWc6wW/EK1rPWwKJaLP925PrPqg02foaH9hw6X
 VR+x9bB+1XIXIph2ytXQTEC21/4SX0hSHEeiupcWi3ZwgqHYGgs8Iu8S2Oo3kCSH/Rm0GX2Hzdr
 nshDN3gFAzc/otNaw7OPqIbaaLZidmLLeY5Tw7MrCMaJrf7JJNzRWsAajUsYoYse0yg+8UeNY8w
 H13Bh4ZvWQPh4XwXe1H/Ez84GVpvj1y8uai/7I9/QcLgjAumLfYUvl2G/JHpmIl/bI+AdsEqE//
 90kFF5xQ5B1+m2pVZUQsCy/s1oe4fYlTligYhh+3I4XkAvJ+YLmoAyL577MRQPI+cfRIf1R98IM
 gGSlncxkA1PNyo/utBw==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1feb07 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=NEAV23lmAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=cAW_sDYG8GF9HDSd8bgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: I9oOaig0t_YUbSC7m-rFQa4GuJckYciq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX6B+0HmezocKD
 VH/KVzOfhFn4cALVAA1ewKrredVSvgUWZUAMTk/UZbjibp0Dc8UNxmvA0lI15Zt8eIbwJkzpf/W
 O+MY9qFB6mknGKlQuyJfUuPO4hrry4M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140052

Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
processor and consists of two Zephyr subsystems:

+----------------------------------------------------------+
|                         OOBMSS                           |
|                                                          |
|  +------------------------+  +------------------------+  |
|  | OOB-TEE                |  | OOB-Non-Secure         |  |
|  | Primary processor      |  | Auxiliary processor    |  |
|  | Primary image and DTB  |  | Secondary image and DTB|  |
|  +------------------------+  +------------------------+  |
+----------------------------------------------------------+

The primary processor is the Out-of-Band Trusted Execution Environment
(OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
that depends on the primary processor and cannot function independently.

The PAS remoteproc driver currently supports one primary image and its
optional DTB. OOBMSS additionally requires the secondary image and DTB
to be loaded, authenticated, mapped, shut down, and released through
their own PAS identifiers and carveouts.

The series adds the OOBMSS device-tree binding, generic support for
secondary images, Glymur-specific PAS parameters, and coredump support
for PAS remoteprocs with secondary processors.

The OOB diagnostic path also requires Diag Router support in userspace.
The related open-source work is available at:
https://github.com/linux-msm/diag/pull/26

---
Changes in v5:
- Rebase on Anup’s DTB firmware release patch.
- Release primary DTB, secondary image, and secondary DTB firmware after MDT
  loading.
- Release retained firmware handles on startup failure.
- Preserve secondary PAS and secondary-DTB shutdown errors in qcom_pas_stop().
- Restore offset-based range checks and guard secondary-range lookup with
  secondary_pas_id.
- Reuse the secondary firmware handle between parsing and loading, and release
  it if parsing fails.
- Remove the duplicate secondary mapping error log.
- Link to v4: https://patch.msgid.link/20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com

Changes in v4:
- Shut down previously authenticated PASes before unmapping their carveouts.
  skip the image that failed authentication.
- Register secondary dump segments during firmware parsing to prevent
  duplicates on crash recovery, with cleanup on failure.
- Link to v3: https://patch.msgid.link/20261118-oob-support-glymur-v3-0-2cbdfe208d56@oss.qualcomm.com

Changes in v3:
- Release auxiliary firmware after loading and on start failure paths.
- Shut down the secondary firmware and DTB before the primary firmware and DTB.
- Allocate DTB and secondary PAS contexts independently.
- Continue primary coredump collection if secondary mapping fails.
- Register dump segments from firmware images instead of whole
  carveouts.
- Move secondary dump-segment registration from probe to firmware loading.
- Map PAS regions only during collection and unmap them afterward.
- Place the Glymur OOBMSS PAS entry before the Glymur SOCCP entry.
- Add Reviewed-by tags.
- Rebase on v7.4-rc3
- Link to v2: https://patch.msgid.link/20261015-oob-support-glymur-v2-0-715435f52dd7@oss.qualcomm.com

Changes in v2:
- Drop the redundant “binding” from the subject.
- Rename the binding file to match the compatible.
- Remove the IPCC definitions and invocation from the example.
- Make the coredump commit generic for PAS remoteprocs with secondary
  processors.
- Shut down authenticated auxiliary processors before unmapping carveouts
  on start failure.
- Release TrustZone metadata on all MDT load failure paths.
- Assign secondary PAS IDs only when the corresponding firmware names are
  available.
- Keep PAS carveout mappings active while coredump and debugfs trace
  readers access remoteproc memory, avoiding a use-after-unmap race.
- Support coredumps for relocatable PAS firmware.
- Free registered dump segments when removing the remoteproc.
- Move the Glymur OOBMSS PAS parameters patch to the end of the series.
- Link to v1: https://patch.msgid.link/20261009-oob-support-glymur-v1-0-96cc8ffcced3@oss.qualcomm.com

---
Anvesh Jain P (4):
      dt-bindings: remoteproc: qcom: Add Glymur OOBMSS PAS
      remoteproc: qcom: pas: Support secondary images
      remoteproc: qcom: pas: Add coredump support for secondary processors
      remoteproc: qcom: pas: Add Glymur OOBMSS PAS parameters

 .../remoteproc/qcom,glymur-oobmss-pas.yaml         | 154 ++++++++
 drivers/remoteproc/qcom_q6v5_pas.c                 | 386 +++++++++++++++++++--
 2 files changed, 505 insertions(+), 35 deletions(-)
---
base-commit: 19d1b4de6d37bccecc3ad9144d279f1baa405eb1
change-id: 20260923-oob-support-glymur-a9945a5328bc
prerequisite-message-id: 20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com
prerequisite-patch-id: 9b6606b97edaf97849fdea4bdb6519c908539da3

Best regards,
--  
Anvesh Jain P <anvesh.p@oss.qualcomm.com>

