Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303773;
	b=UZvwfzcrjGMnCM0CNekegQ2TY7dOwo9UnAS321GzjSL8EPcI9hSbAd9GeonZEQPavPwV
	 NorPK//b7fqR137rEEH8mVlLl/g4qSWezNLRE+P+Dwzfj63rpsT1p5GcLzm4Vsiy2aAbs
	 z8uMYf1ciusfpGDIWdvp2Y7HYpc/LAeLVDgI5FCSyN8+j7HdD9FObZ8/bKfXKAzCqKCSL
	 ZWJVBfuQzmFng1Y8NDD+21B/8PXHEaixnCEU2NPQ2Px+laMIFvXEHxlRElvrucmuer8V2
	 GaVk2C4kMatRX635IjTd51oyPZPb8uNuEuJu//mjU31KxnXoaW6XSpWdq6g2zO4OU6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303773;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=;
	b=Ro9gRvFTRmkSv81qsrTGhogUhIuNypiMy2maI2xokI4DEApFWHnu1JeV4wh220yW5PaS
	 Glg+qD7DPokWNJtwu1tO99ChFqrvkkdE+SkTIiYq8J32gdW9WgU4btw4+NyAjhc1ggZsp
	 UPnT3CNr7Wfauy6NF9vTDbgbIP679nZF5tUgq1mtRrjY994+K2DiIl4ttUFjaEZxFHT4x
	 oKkmwsaV/DDK5PGI9z8cA8IeA8TMMgPnRxkSlJUhZHHecrxbMgVznJC0/DDZ9C3CZJx6H
	 c6MzGwz5qUZuDiTxnGVIbG6uGMOUWlfyeV86NX/6ngfJVYnwAi3ytEeCQoNvnIcseEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jh2NNrxP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW1s6dIF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B192606A322
	for <linux-remoteproc@vger.kernel.org>; Thu,  3 Dec 2026 13:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B192606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jh2NNrxP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WW1s6dIF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHCEW1091142
	for <linux-remoteproc@vger.kernel.org>; Thu, 3 Dec 2026 13:16:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=; b=Jh2NNrxP0pEhHcK0
	JYyJ9Huwt0cXtBTB7B0ef4vrm3YIz2rnDBNDYTmzX24vO0pv9SAVjzUKKxgf2c6q
	jPtuzxwRTv7xFLEnyFwkbFxSvC8hmYpwjuqQBskLIwgq1lnGGG1T8HCYNlbtA8Xb
	11BjDDTPrOuj7n1nIaPPYWkfBPeUBQgv4Zx3r4+e/h5fuj68Aj4gZe9ek3R0L6nW
	XMvPSS0ZN9ZVbURoRCFYjqMdIAA6sQ8uqQEDsy07tG+F9+qkPY3dKNbKxaMMoSPb
	ULGLnB/27ZrI2K3Jxds73i0+vKStnTOeqQ6qAu5cb/qUsJIwTmd5mWy05Bs5TfN2
	dO1Tiw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdtnr9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 13:16:11 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc081f3066so569962137.1
        for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 05:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796303771; x=1796908571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=;
        b=WW1s6dIFI9iJkgCo6D/XNTYvogwZEO9S4R/Dl/sWWJiop7dAdrEF/BVxNFi/MElE5N
         BLhz+QnKX0r83bituSDH2s8ZgccCsgKsAY3t0BQXDFRzGZ/vUoYppAJFnHqeRo6DZ4Tu
         c4YdpVAE1tVY9qhBD6bD5uaftVpfRDQKLrQO+v0qqSsEHb8VDqqTt9I1140kwBvEbweB
         xKB5FBxbn90kA3Glwo1Wev9naiGQbAqKsWlEcaoZpIXYtRiM0mWgRFUYXRQuAKIIcy13
         6G/mp59j4eq81eM7Qh6c2EjE/oVMZZI0fwy5XCy9xcno+9jiHsJZVgV6fSq2b1vFK9zN
         sdqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303771; x=1796908571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjsI+Nls3mRptG8hNcFXqaIssEN2hCiPCTNyBp5teIc=;
        b=o5ZItPCWoAaC23kdQGwWkEjrDgLIOAT1le+9G3gsOtaNGM5vE+CyhU+DaojJnCNjUr
         Dfrl8lE8iigjg+6NvL2kTiuvEe6new54/hT5bx+/HUDGj3A3nMZCtO/EqfkWZSyHkvlf
         B2sfTkOmM2Ny0vRFk7w1dkHNe+B5qkf1ODFlf7XcnPvFRBU8TEgkxuvv8tBogmjWynsM
         LvVsy4FUXnpkfvck7BkK9WmFqBfc5ynGUzIHatNT7IMpagHuOdur02obw5pm/+sf1m0E
         osaSMBKHpR0PijXE45KzBQA32zL3d5o6RxBMDrVusxVpR3+i0d7QGbOySBBPi1geNFR4
         ZBPA==
X-Forwarded-Encrypted: i=1; AL+hErGACZvVCVv/FmQhc3lSTRrNwS4E5QN2adh8kiOXUkd/1MeTLbSE+yv4AAuJ19URaPZ1xDnVLRVgl0aeJBoy5hC0@vger.kernel.org
X-Gm-Message-State: APuU4Z/7VXHGf2MsDc2QINFqFenh+dR7sVYG41j429bW8C5MJ/iax6CP
	NhYHSY8MaqZPXQOKcLGyycfDXXod4uP4aQcbRDGbLrtDI8jhuo8qliCBaoalSLwIiYBVrhR+pXm
	AZ+MawYnR/OlexSjkDGduaB9CXi1QK3+IxSVG0gK1QoX1bvHPXTKZeoGkDR8EBI2Z+ROdikrE
X-Gm-Gg: AZFdTZeFUoipP1pW+NvGit4WR2JrlgwQsiX1w1TjHD/6a4chZjvG8mYfysY9blimEVx
	P/Owo2pnHU6k9wgX4nYNQMRrxCgkG8DRl/A+VansY6LDMUZ/UUqXd7fUSW7INYjK9/x3NQ+8gtm
	3JgEoiGAKqPgNuthXjBE/8WId0oy0u/QyUnfqDU5ee13XJBh439FT5wDixyYf0S7o6OEKB8RYD1
	vXQLIC/94Wews2i7yn3b691Y6H/M7uF3eWRh0GcBZovWJDP74hu/kH48daTjZg3CJT1UElrTxXF
	+eWRAKzC/10Qy70fFftuc1ZgeXgljJkFBZRCV8XoEN0J1oiyc9o+N0+PW1Savr0L6IvR+ttDxQt
	gNd9Q2WDFhkxvc/Vqi3HxvYfuF0SxYND7+1o2Lwnno1X1Z4ZCnnFvtQ3chVyCBWZDGfSlJA==
X-Received: by 2002:a05:6122:5312:b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5f00faf29eamr1157829e0c.3.1796303771319;
        Thu, 03 Dec 2026 05:16:11 -0800 (PST)
X-Received: by 2002:a05:6122:5312:b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5f00faf29eamr1157775e0c.3.1796303770816;
        Thu, 03 Dec 2026 05:16:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfeda1sm1532982466b.6.2026.12.03.05.16.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:16:10 -0800 (PST)
Message-ID: <a25c4165-30a7-4d47-b366-de34515eacef@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:16:07 +0100
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261116-modemsmem-v3-0-24ebc7ed6eb9@ixit.cz>
 <20261116-modemsmem-v3-2-24ebc7ed6eb9@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-modemsmem-v3-2-24ebc7ed6eb9@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -YgT3sc-4HwkJGuijGhbeH-D3HIbwpK6
X-Proofpoint-GUID: -YgT3sc-4HwkJGuijGhbeH-D3HIbwpK6
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b116b9c cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=g9o63O9Tno6azJZ3u-EA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfXxAUoLnGd/7ns
 8NScvYNMEjmmxvnNntc9Tv61lJol0I0zbLVrP8bhZBF5IMOAjYwHYwg+CyIEtabZWVW3ZBS9y9q
 XichAwqA1sbGnnmknMnGR3HxtBa0w10=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfX/W0YQv4H2NQG
 p+hsYLzGULr4tpsB1IMDf0sK0Y/WAtrhf5cex4arqvAk081SojPHLe/x5GO3L9IRG8Uz/lPDsuJ
 ck2wfCXK+HJSJcGRbEK6wpsc1OaaGtixYnP8dYLQL2aLbe6+OzCAl5qrNzn0xiHwwnjjkIr5LYV
 LVhcWf1mh+3LUOIL83+9epDHNMzZRqHVK7RhH/UhM1T8378bpoWdD7/4M9VTdHHL4LcOdedx+m5
 pReKKf30aHQNixzHNYh0td+h1/WC02eVeHlxv4r+DSMMcwsQUkQB9i71DwBQAe3i8X/zX8rEyfu
 5L05G4JjiybMCVDcMyTAJ7n5VeGlXPW75/3bSHFLSM29oXwLciaphprHIu/AvuI/muSklh66FEj
 5s9pFabz/+bKA7Gfre5uYqe6x55VPH5UjOpcMfsoonan4UuwyMV1ZWnAyECQLBMF7tk9+Oihwyk
 62siZ2zGZ+SrP3dyc5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030052

On 11/16/26 4:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
> reads the SoC platform type, subtype and revision from the first
> vendor-reserved SMEM item (item 134) when it boots, and refuses to
> come up unless the application processor has filled it in.

[...]


> +static int q6v5_socinfo_publish(struct q6v5 *qproc)
> +{
> +	struct modem_smem_info *info;
> +	struct socinfo *socinfo;
> +	u32 plat_ver;
> +	int ret;
> +
> +	socinfo = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_HW_SW_BUILD_ID, NULL);
> +	if (IS_ERR(socinfo))
> +		return dev_err_probe(qproc->dev, PTR_ERR(socinfo),
> +				     "could not get socinfo\n");

Sashiko explains why dev_err_probe is a bad choice here

> +
> +	/* hw_plat_subtype was added in socinfo format 0.6 */
> +	if (le32_to_cpu(socinfo->fmt) < SOCINFO_VERSION(0, 6))
> +		return dev_err_probe(qproc->dev, -EOPNOTSUPP,
> +				     "socinfo format too old\n");
> +
> +	/* -EEXIST: the item survived an earlier boot */
> +	ret = qcom_smem_alloc(QCOM_SMEM_HOST_ANY, SMEM_ID_VENDOR0, sizeof(*info));
> +	if (ret && ret != -EEXIST)
> +		return dev_err_probe(qproc->dev, ret,
> +				     "could not allocate modem smem\n");
> +
> +	info = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_ID_VENDOR0, NULL);
> +	if (IS_ERR(info))
> +		return dev_err_probe(qproc->dev, PTR_ERR(info),
> +				     "could not get modem smem\n");

We really need a size-check here.

> +
> +	plat_ver = le32_to_cpu(socinfo->plat_ver);
> +
> +	/* modem_flag, efs_magic and ftm_magic are left zero */
> +	*info = (struct modem_smem_info) {
> +		.version   = cpu_to_le32(MODEM_SMEM_VERSION),
> +		.major_id  = cpu_to_le32(PLAT_VER_TO_MAJOR_ID(plat_ver)),
> +		.minor_id  = cpu_to_le32(PLAT_VER_TO_MINOR_ID(plat_ver)),
> +		.subtype   = socinfo->hw_plat_subtype,
> +		.platform  = socinfo->hw_plat,
> +	};

Aligning the assignment operators is 'eeh'

Konrad
