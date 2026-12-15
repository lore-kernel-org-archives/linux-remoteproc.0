Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327983;
	b=cXR0u2lfv3WqkzJyOgOVjYvbAac6ZZX7i9fQw7x8E8vKzFYEl8KIcLsrC6u4Ssh1cm/I
	 kuTQGzIh/7IE6foGhkKK1ytQogPsfN50QPeyTLU/qIKQ+iNtEa4N6GzYKYceUoMkMqomr
	 iyHg4hqh1EYNYs1YSjDCK49ZpQutL2SuHMqN8+kqQcUzBOS89/kF3MwBJ1fVCgbwx0Hly
	 lpitUEC6EAGG1SDHr3+iipLx02ZGxKT3Fr9DR/sOf7Jhgh8/MtM27liBZDqIqZ+/0kRAu
	 ZYggvLUxq9AMY9dJhXSJem2zlglasgxCzK2Xwyad+rU9z/dtwxFOoo4iJsSVb5jkQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
	b=EFB6P1fQjnnx5WQ5eWdR6HAtsohjKy/OYKoJKkyQ2kXbOjQGjbZ3LKoh9lovEd6DII1i
	 r4VvX4E71u08eChJq9cf3p7xgZ8BN8+nP1MYzi5sBmXpBeKBGZK2l14RNvCs6YwLvLSgy
	 ICz5E+xiThkRHn7859pdV9mwhY4SHy4LvlQAyrV5fIZUKMlRa8lDUniBTUwWzJU1A6wyT
	 F8NzbcnOKkwDIeNePVCFFqlGp24bqGbQQqO8q8/zC0a1vbJysYRdy5s2EDiwBmKFS/VwP
	 j+mJP7O2HvwNPbU6Q549Cl4DHuGsfMN1df3LKqkxVhv36dse1WU6JO5b0zrTg8axvgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ly6YZoQn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B429E606A327
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 09:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B429E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ly6YZoQn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9DgHu2932579
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 09:46:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=; b=IV+ra+lX/dZqIsFH
	PXL1MpGpHUByZWEy0UZXK2joTrlC70FRJhrmGs6TgXFXvsWx5kQkkUqdMBgnTA9V
	ZlfolBUkOAe/4wHkZATXSfNkhWLt1j5ZsIidXhAIC4ZwByh1m/cj/27rks2Z9TDA
	87OXm5fy+HwAxdGQMc0JVWvI71LhEPJFvJCuSmzP6lhRT1bmA1DLX3hYaxFgSY3x
	MS0UnMmcv0QxhHj6yeaf/7cAJWbaYDzbNXEfzr33xI9n+ufGcuAjFZZ2JGRbekOh
	MYKe3BEzOH+F42TFxVJOAVT/d+fXnDCVIUFuGvHmAiM1Z2R3lfcbPUI6dezFTh2P
	wMxdjg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51h0d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 09:46:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c7a10ce9fso16300885a.0
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 01:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327981; x=1797932781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=Ly6YZoQnUYlPq5uT4ztlZaodZDgMt1A0ziUluJ6rOgIKc0yGfsy6mn9WLMj7y64Gsf
         zxy1xOZ3H7lfOmavvDotDRD1qEZXvKi9TuiThScR+MJSvDknOqBQHR/3ILbr6cDyVp3g
         w7PfFQffcZMB6Ax4IawOVf5YaTUvQB62twEP6Sc4uWUNq1HbsXGLVB1f/PWLuWMI6wZa
         HhAFe0COGf9/kT8nhHfckJl7oHmvcLg/OMutVGjqREinftHhe3bqXBtLTZXCGQX18ePn
         qhOJVYqjBX9EEX4Kdtuklt0uQNQkmMIYu8EmiG7lURxjuK2SDVM3ESwuyJb1hK0Dam8o
         8wlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327981; x=1797932781;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=ZbTdZjR3nWxqNEGDbj1FgkzYcyul5i1dgl5djhgp9ZkdiT1+57bU7QOxlRDxKG356/
         gGeeOglKqCAmrOu66cvSFncrPgAcBpxaa9PAR5bM3USRMmWxCjHS24rXGDG6SNnurXh+
         H5FFBVZedqsGApUM1fspt6tRugkRI1achULkkPR5Xfxymjr7XZ09Kgkr20KOujjnR+8x
         8whcCXiAuaGTniQQ+x/R7bLE3zmD36EznejMLMuWUFNuWdZelGA6D/Z3CjxeKzyRn2K+
         aEpTW6QdcW1/Tk6FGdvlYSfwGhfTk2OHJ5kY0qd7sXmSJx/knHGACsoOMFRu34q/MZ4z
         rnBQ==
X-Forwarded-Encrypted: i=1; AL+hErGB7JeuKs2r65yfsfryTGA9YPZUMEwUtDA0W/Zjzci0YpeSM2GNIrppL4Wf9FBPp0XgZp5tiIxH0GZQ9+xS48eG@vger.kernel.org
X-Gm-Message-State: APuU4Z8th1FtA4sCdLwgjw4rjWgpN6t3LQG4qIL+S0aIAAwaOrMXX3CI
	Yn6Fg3kZRfw3yX8ZJbGP4seqS0zChkqWAx7cX2McjqyAHx7RqLmr8FRGzC5wJhc87QQx2/4a0zv
	tWySeoq3vkkUHmIvT8Xlcf4ba9ymA2Ie1bg7A4Vvm8Fa+yHGMuxY8DvXT0FAXjoNwjdT+6NJy
X-Gm-Gg: AZFdTZcJkx3o1Sakbr9yD7WweYYX2HQD3AfCZHBhibZxStLjDC9wTgjd6zlVuTnuNeE
	3L+Dwu7/R9hf+bb+Ve1YYRXMja7RKmH1g2bBiivJItZOo58/nRd2YxbnZVdfZ6b3j/os4gDg6tZ
	LN6tg0mbpzdGMggfGEPEDVL8rrC3gConZE0F3LByGNJXdOq2amYC/BV2rQPYGQ8YrA/tWeYoxfs
	qsjldQ76E2bx3uyhs6EvHhY79Vw8e5y4BA4OLOzecskcgssS/XjD5KriXU1SiP/hDdNJXDAUXcL
	kcyVSAyGIfmU8JlmkqkVXNIVxXCY80B83B6CzduP6kEzwBG8ENcs3CM6KpmduX0GbgvIrXUeXdu
	Bi0TQQ2EZx/KQ7ps5j5XDAumVgbb2ylDkV+F161TvSkt5TxnJSW60s1mqF69ek6Pqxl33cPY=
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247868685a.1.1797327980817;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247865385a.1.1797327980254;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036263d9sm505404a12.1.2026.12.15.01.46.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:18 -0800 (PST)
Message-ID: <13ee244a-243f-472a-b992-1afc2a56f16b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:12 +0100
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
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b210c6d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=OuZLqq7tAAAA:8 a=NR863tVgglks16w-jwIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX8ceho6FIgns3
 dhSuZ5OKRLvS/9YSQc6L9gpTtkzoREWZz1Yl8PgDcfNPecNEtBjGidk9NeG8NPvNFFjiTMLc0AD
 hB5li/VwOFiWBvdyfeRy4PYDb0+7j7IDyGr7FXtw4bKkBI62h+PqCyEQvOL5f7H72xkWB2Zpgnr
 IXe+EYUMVsdnnshzLIYIlHIf/7h5knp3V6KLdsJmec7vsmxF+M0+JFj/DYorx2GZTSK1kNabbEI
 ZOSUF0j5oIdPLBwMPdUHAme3/Z0Al9FdLn/rpPZ13xoUEJ1u7eCaqCN8vcRzT19js3x4I+hVUwM
 sDcktxUoDktZNjyvh/DcbDd9EgpsFdF/y6Rgrc2MjEPlmBLIi95vFSy1E5dXQQGzNrmL7zza3a2
 3mD3qN9OlMclyQubVmo4QrUTr0xJqtjfm6Gq+Xu8oqJ0vpVzQ7HGJEZD25wSoyPwgC94vkvlkCG
 UKmae4KGkSekVJl1SXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX99kIrFjCl3bl
 XcRKl5/430wakdgROvzQgjg6FcsM+IQkvKVkN8phNeE4q8YgR7f86b8jeIa1GQpE9zTHuVLp54C
 udtJm0TqSijaPue2GumAYn4S0Pe5LYA=
X-Proofpoint-ORIG-GUID: XNoVYUvtdwq90ml6IbGDVaTDUu1Tv9EG
X-Proofpoint-GUID: XNoVYUvtdwq90ml6IbGDVaTDUu1Tv9EG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
> 
> AI help is used for calculating qfprom nodes.
> 
> Downstream reference for port is [1] which is very lightly modified
> version of [2].

[...]


> +			blsp1_spi4_default: blsp1-spi4-default-state {
> +				cs-pins {
> +					pins = "gpio14";
> +					function = "blsp_spi4";
> +					drive-strength = <2>;
> +					bias-disable;
> +					output-high;

The driver will assert this pin as necessary, drop this line
(also in other places)

Konrad
