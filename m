Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328023;
	b=kl3E0dcVA2KZnbgsJ6eAr+1Le2LbXaPFuTLihoBel6lwkq/1uMH6COiVLvTJiF8Kqe+M
	 rgADuCJ5wowN7sqV+4KxepLFqWM55BwFqMxkfgtIYVskU/SymQAC+x8AXqVJ5FemtpwH1
	 7adFUnnGG+i8a4KT15yRvgnNF+KYBNsw9NzxvkRfjdna/BAnd6tcyk840kW6ALMcSQxjp
	 HImgC1mTN2dv/Svu0ek63q4eyJiWG4NZdSyu1fIj6mMyUTVoW6wh31fsjGdGjCyU+1i6k
	 LQCo3dlMOEhFJp0vbEJN6AYnlYdq9CtxnPbHm+RHrlSS+6FZlffHaAmnFl5UR6l6jKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328023;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
	b=fWJg1qH2pojQPCb+EIpP0H0/jb9L+4w7noInGOp8LPMVoDRHa4xExppOQ2xvhJcJIlrx
	 P+c3byNUiTjxCQ7KbrPIluGbsKQpBIJvpbjEJuExW3FYzVZc0HG/veI61B87unZeV9rra
	 4M9FIKL3soXuKKtkcAyWA7FLMtgGXZFtN3vhD2lADPzX7LTy8+AwBGj20KhwugGwXgHN0
	 2JDbhHu9efEWAvh6FqpTF//XWuUjhAzK5WgP0qlM84Bn0HQ14tzUOciiyfj6dmwkAuQh6
	 JNim9cUoUN78womkZSzYcr2kknfBMywqEA4qyACdGRFD2pkQdy7FE09HXx52GFBUK3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S/q59zJY";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DC0606A329
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DC0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S/q59zJY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5XtmU4029505
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=; b=MSRCJ0qyZmPy+DSu
	oj5kpeENZGagHjPhDJAPPavRkU9TuMMz0KhaGRHHKgMjS01im7ZkzAxR2sE5K3rI
	n3HcPhpHMLqc2rTePGWmbT8IBSN88o2mvyolUp09mryfsa1jRw0GTEgWF0qnI+y6
	OloLpQVav6FMhFGwbGkNMbtZAIHV6EwbG8VBf4B5SV42xA8PZWj9vMeV8xVaeTcH
	ac+pg3Bywyup7soR4414IvWs47vbP13GXkFVF7C2v+qpc4XbPUvnqyUWB0DkaDto
	ywWaaMVSwSfldhG81dE1R9l9wTyrrRHB960yizDpWcIMpc/uvAVgvD6YBUwxXaTd
	MCyOPw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh091c0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1374461cf.0
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 01:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328020; x=1797932820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=S/q59zJYeT6lO5rEoN/B7yFg2Hti7V71+Jo55DGkwuUZroJsxZ2NEWNX+FIum3xyUq
         tDj5f0e6q0K+4/p+P/ORZxGVrHg/o9TWbsS71gR74CLIPtZgVO6TnOGMoVk0smTtPh6W
         ES3U353xS8DukuKhsnib8gfQxnb9W4Xg7kBrp11P7nzo4p1ZkwYNwMO4XJT7rIBxXzf7
         5a4ZJBBpu5SqJYHSCP85RIY9+RaQjsXx4ZDSSEnIDaPCd6KqBLGoVmC7DThLgLdu2/YY
         DZ2yhBdtKztPZ6toeZMBog3EzpUSh7ZFJkj0pCfCXfs1BCGF8e8ASNINeAffbl2XafEW
         XpeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328020; x=1797932820;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=dw7o6ctRI4YE3FtLNGU1ALlvnsUuTsAQaUnfSnSXqcdKohlp/LPyydYKnn3HWZ/UZ+
         Rgy0pXLA0V+I80GE+RDkE7JgdC49J4NM9UfwVnujI3R3AFozZs0TQqTbNlY1LIiS2/SP
         Pg0iZfOUGIi0JGQP4oFk1qivq+kRdBLuxS+E5JNy1iNgaSBja2q6LGx9UhhNEuCWqADQ
         CW9ze40oujcrlfvUVj7bPC3ZgmfdikGcPv/oO079IzgaN8JwuPU8rO0e2UQnp3ljE7cy
         /o/owgKyeinR39Rzg6yVRcRzBnJktXe1jz+oiGXRffQEfOeSba315tmPac5u4mmoOfg9
         aNNg==
X-Forwarded-Encrypted: i=1; AL+hErFJtDaC1QiFKjn2JDT6wNgL5qEmniw8kidrlq6FqtRGucfMA1kEB6bX4em9brJqePB3M7sG62nEn3q/T7hytq+8@vger.kernel.org
X-Gm-Message-State: APuU4Z/TSMhbXSGzCXG0bqBEoEDBUahfUX8Qt1JYl4mVDlaoiMHC4K97
	qka2qG+KMwOToHmCvHudH181z3uVELKDmPHS0IkSPYCdWyoRg79xlgnmMTTQSyvHgjvzDu8/kJl
	wORkf3hY1J28S4sFAnfewgkgqHQJAKxcbnW25WW6nw2vuy4pIuNDdffeLYFRE8OJ/M93W4ODh
X-Gm-Gg: AZFdTZeDtOTkn9AFvl33lQvIarGKW2xLiH4iZEixOsf7vwR3u0G5ksc+5KyPzhsoB2F
	KbQq833Kz6+2LCT9NOK+KGW77rh+6EAW0MfT5TwKPKnbwKn6DCO+gMsQtYKiXHdbcmrbB71gJgC
	AecciQf76aUQxNDfUzhYoLptMJYOgoCIBqXwauA39robZLgHOJ/o1gjF4OkqrUPU3vbqON32zpD
	UXDpwdKgnQrgPx4UhNL0BUIlbNhoZSSYn0RTz99XtH77LzmD2ZJY5NYanDtzKlzRLy0NgSoGKq+
	iV5FVhAroDZyf7vEKJJycJomdPrtpMAHbzMcR/lsfbSRxJhOMLF03qL0CbLSzlXWZoUnNvynt47
	/VNSzmlZQnHMmAedsd7HZoYvRnNRJK13NRPQXwYsyiecFUd1rBuDm8+PZXYNSBhvH/gatbF4=
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945591cf.5.1797328020008;
        Tue, 15 Dec 2026 01:47:00 -0800 (PST)
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945071cf.5.1797328019478;
        Tue, 15 Dec 2026 01:46:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39882566b.7.2026.12.15.01.46.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:58 -0800 (PST)
Message-ID: <b4d5a964-2f0a-4091-89bf-28b1b2287257@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:53 +0100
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
X-Proofpoint-ORIG-GUID: WOl5ynej5HLUKm8cao1Rgopcs_25F5sG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXxR899kQinl5C
 VC/kfYC8ZBp6yL+tVg0OlPa6lxm0Jid2Rrsh5QUJB742q7o+DsmRDQ31lA6Z8NrwdopMh+pWlol
 AKs7oHHIxno6Bi8OpMJ2PqWOSEkoZ4CjJZo6SS26vXkuRBkzteSOwintS0ccjuigIV/I5Y9Ai3b
 uL13Y/88kDc0SOJFPRNogIjHRZuRJHYSrofQ1zDjC7mX7CO1ub+IPEtYiA04DMz+7s9aLGEAljs
 bNasTxDepaXivi+aNpKh0E9HY8ZfzeEsKcSZoCtlfBYtotkO0mGbW7xTFOgv8OJDH/dvF7gasbu
 Fo/Qq4bIvhhZY68nvTwfL89dabTAD1NeDF0sc37S0PTD6zEi9vZhOrPGldOM18vSyik/ujRSZ3o
 32aBGq74k3aDUwd0nwinmkySt+TpMg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b210c95 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=WdQf8cBVrmNyLlXc6-YA:9 a=QEXdDO2ut3YA:10
 a=TpgoBOgV9RAA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-GUID: WOl5ynej5HLUKm8cao1Rgopcs_25F5sG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX+rghJIQldiYD
 F6KvYdBGoA/8xT1/gN4rOvg5ELPQ7YWj27PO4VePKaqEp59EUHCTKAL71z0l/NBkuNgnRkO0n2c
 pzMJoZ2cluQx4dnvx1/mKFSuBEpjxG4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.

With the other comments taken care of:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
