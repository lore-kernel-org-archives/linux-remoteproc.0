Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328003;
	b=GjGmKlmejCIpk8boEO2DiOS4clUHP1wT0sElodjH8pGFHkAWfIM//inooZuAQvkqz2ad
	 y/QQyZiU8E1Ig108fMWjEnF1DI6LJ2K4DBtOP/DD0Q8Mqv+zUXrIt42Af4DLpH5ZW5Xq4
	 13t3SoW8mY+GaAiWOwJwhcxBdFIE+qtZkpmgwAwrQ/6jjvVRW44d1Wh5+TJaQJGyuHIxx
	 bL5mPWDgIJV6rJACV81AkLBi/MX6YpUp40fY3UYUZyrNbfmyZHYDT56wKI3X8+wH/32I5
	 +grFjkbpDq46eQsqOKBBw+CJX21ll5vtuG73I2uiHzZ1BUAbt3rTzYqeOE15g5cvUCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
	b=BaE3pjKtTNOpF5vwQ1RLYShfD7KQzUadYW5qyzRwITPUKpF0pD1rAG2MNM1hbnZBJEJ+
	 7/BSuu1/PICzBXnhldgz547fscanFFKr1/jeX1NhVZnRdRyNigZV0q7GeE8Q26za3dmDt
	 8FC/GyPENoe6UEDxmI2xpbeejf9UWANG+G1+G1BXl90vam5LP3GLTZyms8XShqhTxkQEL
	 3Fi6WolI0DoHFrMnHbkm4TjpyTaFB3RLN8szXAcc+DtH8RkNiKHTE6Xz91mYust0i4r9U
	 1xOYzFgH+xF/SPStcIyhepJqvCiG+eYYtbwZ+DvdOmsxIOVQmcjHxTZz4VkDPGv51bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b6p1U6da;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50007606A699
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 09:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50007606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b6p1U6da
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Kpto726360
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 09:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=; b=Rq7toguDPtAOJZP1
	ZCaWu9uwOxQbRMJ2QPG9X1ORGxy4BDqz2K6M9jUrzBkozJ9yJai2/otiWzd+eCc6
	xd/Kw2MawyX1mGIT2pl+fsRa0mpCD7Y2N/GcqHVGDCWxey5xmaxKW8nnI8SFq4Pl
	pSrcvhNR3baRU7KN2VjuxE5q9e6Pb3leZ+dUjSGtypb2B5zCLkDEtMVbY2IxaGaW
	KetbOfB3HFyXYtv/xOT7wQkXD5+nCWedVE5t2cWj1XhOW9WUXwMZyTeN+NV6HCWH
	DFgSp2HS3bCVnKusoK/T1pODwfP+0/d1qv3VyblMsn5UlkFYkKWi4Ji3U0kPhcZI
	eEnOPg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht0g0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 09:46:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1373621cf.0
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 01:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328002; x=1797932802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
        b=b6p1U6dagFr6n2XkGDnyTBv341yfDFWsrBDZjFVm3FpHOX8/KLhW8u59TV5u/FuzgB
         fL5DLYW8R+Z/B9tjCzRW1IBTLTTTau3VxZRytCpftv3IX43OUyazav35GUZ8lvYopsqw
         i7Yr2PN8ZCSGAwa6unORLkdigu5SGu9S+rXnu0/nIP1O0mMEOx/QE1ZnHM2f89Vm93Va
         vlGc5ccu4f8b7K/t9DlvRI4+6twJGUwNMq1sVHW3J+i2SSlqL0VXVa/8Dw9H/GCnH2ve
         rIBXlWwRoys/+5s3HgawsuXKwy5S3pB4/3/GjIWuULg3j3mnlda7rhebar/c66jHHBLe
         T8FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328002; x=1797932802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
        b=RZMtvrkF9eeCX9mIhToYvmsZt0MXs746tTwZTjN27zkaVVFEqRClWi7s3hXTHAjvrD
         P53YL7vQR+4fS8uPinfQjZLvb57PL9vdij/bw0v2k66qeldEEvjujpDZtbVH/9RPiiRu
         m/8bVCmTZO+XURRtm2YXZ6S/se526oTCbRaTRhAGgDQoeXVrCkMyNy5fUQP1exkH7uOx
         9adcsFcXKoS0OcfZDSAeGrkAiZdB0UdLEFUli9WU7xfcfg/aK9lrQiS6bHaOnhxKumF8
         jNOhTQHFQ6L/LGzEVphNqytwgnHeAWl2Fuo6NKAFq9E1+4FyntqIbXNfRugcruy6SKac
         kNBA==
X-Forwarded-Encrypted: i=1; AL+hErHLCa3MGsrzU90vsQoLViFWDe3Pz0EFA6MjLdqpAjlkhDm8QIHlYVxOQcB0Ofr2oZyRkS2M1zYotQAADPLYYjO6@vger.kernel.org
X-Gm-Message-State: APuU4Z/w53Rl6KvQNbGDQpMH25p4LCrqzvj69gRF2CYLFDN69Cpx4pVB
	AWVal69CjI2ljFgFWpaRbjncBEbOWZAvX/reTHUqgj1YSyT66Se6IWag0cilUUGUhhC9ByBrswN
	x2xLIXYaHkas47EVVOuzGzdlS1vFKhdq/pB9v4k0F93G91bvIKgvebojKJ24KNS1uAg24a/YY
X-Gm-Gg: AZFdTZc0C/Ii7aFYgiTQUzBSp6svoN9XsaviGNPHApiXCgt+vt/izX9PV7m5LMd0lSt
	bZdNRe1lRdXG/44u89pnGDl7/Sxm5Kw0FWAIpbZ03G+I3TfjhkbUlFiCGXPfTgqobmHP/gMr4mu
	yLHXGUTMVRB8hDfabk5fuCLpqzpns5e/QCayc82pdJfr0lUkn446yoxfyxFWNl3/u5CgmAAdpzP
	v2JJkfP16WmTbhobQ3OfTiFaDBNJ5EQQ9iBPNglz1qc75ZY4jMtjy7b7Ystll/K/tA0NVvVEow8
	DCE2gemjLph3vwgQ45uLsAikZHM+P3tokzLHgqdAa0xMd3ZkyE7xcVIDte0GWzPsKN899bbcaqf
	9WYw+dbIVvFHTVBba/vsO+AWu9p00mCzXROKHufc1fujawhxTUNzEN3s0VVLJW5JPpbyJnfU=
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr33053241cf.0.1797328001769;
        Tue, 15 Dec 2026 01:46:41 -0800 (PST)
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr33052501cf.0.1797328000894;
        Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39857966b.7.2026.12.15.01.46.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Message-ID: <3b40bb93-e3b6-407c-afcb-b6b12fa3773c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:35 +0100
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
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX2+PD21RXd16H
 +rOKlbuXUCwrhQO1yPE+rqwfh+/+JFRLgbMw/sIVciYKU3AJ+LkNJWZdQlj2GEX9XSvws4M/cnp
 W0asw31+Ru8fci/bcwCIMkdRXnj6YfE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX+zv0FZSiKQdK
 ofXxgVeBwlrxULQUz751CYsM12UcyHH1Qcq07FSiGObaC9S6TPIX5BYz/YfQ6LvHvNyX4TrT+qI
 rqiFVptGbqcI8wPJulgn+tBZYDzo2I3GjxcSrGr2FS83LBqnphXUwO8xuRmfo919/qslkHnmEM7
 ErU1x8o2vKq1MvEzmsgtLthfAnfq4KJaTGQOGPULLN5eIBZHBqS2BnZ74+yw7Wd/dzn7w0gytuh
 FZwgW1Y/EVFtmdMenmdIRxH2hFd8MEpKIkTDATPO1sFFzMgS1Hj90ATnk/eo/RADx6XGJqmiNlk
 I9QlfaZ2fOXTuYKcnVzKZ6GfiX6d1jTQgieflrldFa+guCxUukr25C246viYtQVinX4FIziGKAd
 X9zAEAecbZfz0l+GTDxScOlbgRaw7A==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b210c82 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=OuZLqq7tAAAA:8 a=S0lA9zPEKkImxuqWPN4A:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: mmq02FeStsckZxo-TcfJRnQYfZCgdTYM
X-Proofpoint-GUID: mmq02FeStsckZxo-TcfJRnQYfZCgdTYM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
[...]

> +		usb_hs_phy: phy@6c000 {
> +			compatible = "qcom,usb-hs-28nm-femtophy";
> +			reg = <0x0006c000 0x200>;
> +			#phy-cells = <0>;
> +			clocks = <&xo_board>,

This should be the RPM XO

Konrad
