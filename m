Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974163;
	b=pyKxm45VBZrrnsANAqqVlAn1gJJr2vHHXhG1nTkiCMjazvNUCQg3BMUKTE8FSfPyiGvt
	 4+9VEYqXN4So2HeHwnnnjIUZ2pHUjr4TuxUzNy1FUJ7M/DB1EbWSFxJul/z0oK+lu0BIS
	 J5mFCOrtHMFMDMJwvPRoORrG8wyTMVu6pTMuluR2Gkfl+hh6ldQHHqiIbqthWDxTUi2k1
	 BXwhat2mNX04S/11HX9EdD5iztNDnav2iocSnoO32quxaJ/hhhB9dKmLcxnjo2uba5kZo
	 ijqhMqQAmQ01ZE1I5g/IdRNAwiCpsldFZ3L9/uhJUK9+oesf+SA27/F9SfGS2fDzubg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IAyFuUiGFeCL/sj1LrZ1V6xdrofmgYNF/avVUXb2E9Q=;
	b=Zk6pK8y0wknhtb2rJKfeYuZNoJkCKGXEXgz4C9kFzwHrv3dY0Xz5WgqKK+oU5b3Upolu
	 pb/6co7gZgjzoxct+bt79cTARnFBAyp4up9JxksU3Uz86LGvDOQQOZmEf3OPpRJEzO1rm
	 NwyIgJq0Qe3eRMEcXbftzW6QVthh3wMoC8c7qLgYXoOiL9JmQNmlMHW7l9vBIKtMCg079
	 7uLW+ZvEEVgB6auhg85YWiSfPelGhY+Y2EJexZKsMRwLTfyG0GP04AZZMWCDL99czXPko
	 K0xDV28fK+OitffEbg+4GZ5Xj0p/hgS4Kox8/7qBou8GIM7meE79wiv0vA4V9R6LFlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MCXLHPwp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hh7NnVUF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DDB606A31D
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 07:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MCXLHPwp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hh7NnVUF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6IRc63532812
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 07:29:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=IAyFuUiGFeCL/sj1LrZ1V6xd
	rofmgYNF/avVUXb2E9Q=; b=MCXLHPwpD+C7DJCW5lRiXa823iR4b5Xj7ru8gZ6c
	J4rLTlTOOlJp+lX+wRHdOXmhG8wR/2QNw3dJoaSaPoRwBdXwRp0IFTQcitaiou5V
	tc46ilEd6wAV4d1u07m4X5XBcRnYsO40xYYAGy7bvfaoiw3lRYLumhDrIGwWsPeM
	7tM1L3fd1RqDnZgnVnjQDd8iQv/uI33WX23KkxWTXsB/1c0hH8+wQA0V3WHf7oKW
	yiVOxSc/9RKDHs+7n06ldIqh84A+tAkf5yKzH5kpVjbsHXmU4x8PsrYb1Xm6Ccb1
	QZECrzoT7Dy6EgIbJ+M+ceOhDxxoE5/UWx7VgCouYfeXZw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv085x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 07:29:21 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0a5868265so4395305ad.1
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 23:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796974160; x=1797578960; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IAyFuUiGFeCL/sj1LrZ1V6xdrofmgYNF/avVUXb2E9Q=;
        b=Hh7NnVUFM+G5u6iq18jc0UT0WP5r8qQvI6kT0WhXfCNhRjRVB63b5oL9EPvYW4q0Xl
         0dnnZCvNXtRZxuEKIiewXZVPLqLJ2L4JhXeCQTXdT/kVpYxT5RikJPMduhq2CP00s2TZ
         wwxu4AEuQDO90UcoDRPZvP61xzif1AYteStSNW3thjlo6pQ6kVGjfi/gXHu3/56U4hdU
         GchvWMlgLdLd92I1WKLxcTsW2QbkwN3jbyca/G9RG1Aaj0lfCKYHt3lGqrvltTGLKlpg
         lz3fpolJjAf2HLNawHxuqXPW69cQmLzDPc89QhsJPc14gv/1PorVrOcsD7DP8pprr9+a
         S/WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974160; x=1797578960;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAyFuUiGFeCL/sj1LrZ1V6xdrofmgYNF/avVUXb2E9Q=;
        b=JBoMH2T0De/VE9pYoXZYwjx4FKWuZovEOyf6ZdpnUBi2F8o60kLnNSRy2v3zE5QykP
         enQ8VLMrVCI2nX4nhiDEQQ86BOhfL0PkuKVrTuZteraMGudDhZmseL/kiCoMMp3OlVuT
         e7iCR38B5EqAEVB2nMcIHIKfQsR19sGKYgW3rpmVRG/ncUTR7R1xWr8Dq1RyUoBtSY77
         MrJiYSRdfiVTswaa2Oq3G76GtubLsd8YbK9HscGeSifwZWqIAObpXW9oBxvc663WcsH8
         dsJy2xH6uiWDkbM1ryFZb068fC/5M+9AQNbeIY3zRjUOlx+HdP75a5lrjh3aMxuoNiVJ
         g8AQ==
X-Forwarded-Encrypted: i=1; AL+hErHVcabBzFYVOkWTvrZJOvbccbPERy0IF7Q188kKZjWUrIBJkwiIuz2Ioa/QWXamm0rTHfl3DRfV7aZD9Uizaui0@vger.kernel.org
X-Gm-Message-State: AB4q+uFWOI06GwP7SI8O1uGFQvH0lsVx8xK4OhRixUiCENqKuVti7ZeH
	iKccaes3wbaDA0XrHsu0IHcDoXf9JLaa6Hl1p0WqRoMjxzwyZKBOXsBnyw74AnZ8o+YGs6kDUcV
	UsVx7JovBB7QK43/sFfhjkbV+xNh9uUuQFcncectrKv/vsY8++bdPpeSylnYGEQuMJcxNdIO2
X-Gm-Gg: AZFdTZcE+bV10jlGYyWXOaT7AXJ0t/vvfoHrbeiISvTOA6bk5tnf2inNLC8ENOCW8HO
	1tc15wRAcngpqF1UcphqaHtOFtzie/tdrehxCXJNSQJPDI4O4/SOJ1/h3HPZKKpcPBWEbeiD7Wl
	8JjVGj3LdMon8cMiyRJo1NM0DOfvH0idDOfXFJEF9dXEk2kckR59nBOWa7pxWWF8kpo2KklD++8
	HnJOhh42+VlMbRVKvNAXpkpmdyq1XF48q7W/mtJl6jdpH0IvexgpWSHyhBuhNxRpsgPa/Aw0oIE
	gL1pIkEn/05ArtxOo6w48ZM6nM+JWXRVVmLvTGpeobdBgVMU8pkqJpjpEkViy2pvlt7km8vNQaP
	9ietKs8d9Ra7FhJq/djiWNqkbRULtWrPsgl8yXE0u0VK2U8dWWKjQezk5sLSn1rZdqOTvot1zgX
	kr2CrdS79lfTUMv4NJcd9boJnFfQ==
X-Received: by 2002:a17:902:e541:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f47b8fb994mr17170715ad.29.1796974159756;
        Thu, 10 Dec 2026 23:29:19 -0800 (PST)
X-Received: by 2002:a17:902:e541:b0:2ef:fb5c:36d8 with SMTP id d9443c01a7336-2f47b8fb994mr17170465ad.29.1796974159250;
        Thu, 10 Dec 2026 23:29:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990e57sm10223305ad.33.2026.12.10.23.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:29:18 -0800 (PST)
Date: Fri, 11 Dec 2026 15:29:12 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Subject: Re: [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Message-ID: <axumSG_gloR8IES-@QCOM-aGQu4IUr3Y>
References: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
X-Proofpoint-GUID: mJ2iGBQSmjQTvbDzMgg_ka0-4btIdo5B
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1ba651 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=EbmjFad9-Y56oQMUvNUA:9 a=CjuIK1q_8ugA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfX42DAThKGw3iG
 cGCatKRUUnU9BrjY/Jo9uhorEJZbJC/d8Ai9A4OeGW/heUkT20jXoBHp0DnEQfAUHAXjuhStzZb
 yLhf9rn7UnyhVeOnFAHZiQk8+rSfP1jr0lFEYr2gJoiFiq3ZNJFkxpxmDRfUDy9oD6+yVl/6O2v
 YGzKo8S3T9yu0JVNZLvfsZxTEyli38nEphbuixv0o6HfKHKEtsSQd1SLswkzOljeY8y+VAX+Ebs
 oou8+/2cQWkZr+JjfAun7VutPvom6U+U+qSZ/Ar7Q5JGKa0eBQG2zAlEzur/hLx44mkCpnfi3ty
 tm4vdtlDCcaD6OBOhY0+ZBRlvLmjnT1L9MOd5lBgROVPyKMemK91veRFZc5bdiDQ+DQhpPmFjQd
 bLMK9QUmrt4dRRMvrmY+c5XFV/9rZ22YsSkooDsl816GlP2pT5aQQ1IpYFHlo+4pMXpSdaGUoQe
 sN9UzuXRdpyIsKBlJkw==
X-Proofpoint-ORIG-GUID: mJ2iGBQSmjQTvbDzMgg_ka0-4btIdo5B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfXwHD4LFXMt485
 3lkdaLUGbEmRV8ygADbd3wd9AAoUWX4us9TeBs7arsjEQk0/XtwydQZvimYKFEGuOHhvkTHpMOw
 tP1uGiN0d1VutNA+ZEqOWsW9XuIY36U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110029

On Thu, Dec 10, 2026 at 05:49:13PM +0530, Anurag Pateriya wrote:
> Nord boards currently boot Linux under a hypervisor that manages the
> IOMMU streams of the remote processor firmware. When Linux boots
> directly at EL2 without the hypervisor, it owns the SMMU and must
> describe the remoteproc firmware streams itself.
> 
> Add nord-el2.dtso carrying the iommus of the ADSP, and CDSPs
> and apply it to nord-ride-embedded and nord-rrd to build
> the -el2.dtb variants.
> 
> The base DTBs are unchanged, so the existing hypervisor boot flow
> is unaffected.
> 
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

[...]

> diff --git a/arch/arm64/boot/dts/qcom/nord-el2.dtso b/arch/arm64/boot/dts/qcom/nord-el2.dtso
> new file mode 100644
> index 000000000000..2bd816ef8703
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/nord-el2.dtso
> @@ -0,0 +1,28 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/dts-v1/;
> +/plugin/;
> +
> +&remoteproc_adsp {
> +	iommus = <&apps_smmu_0 0x09e0 0x0>;
> +};
> +
> +&remoteproc_cdsp0 {
> +	iommus = <&apps_smmu_2 0x0360 0x0>;
> +};
> +
> +&remoteproc_cdsp1 {
> +	iommus = <&apps_smmu_2 0x0760 0x0>;
> +};
> +
> +&remoteproc_cdsp2 {
> +	iommus = <&apps_smmu_2 0x0b60 0x0>;
> +};
> +
> +&remoteproc_cdsp3 {
> +	iommus = <&apps_smmu_2 0x0f60 0x0>;
> +};
> +

.git/rebase-apply/patch:94: new blank line at EOF.
+
warning: 1 line adds whitespace errors.

Otherwise,

Reviewed-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
