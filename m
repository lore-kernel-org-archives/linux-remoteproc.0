Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431286;
	b=M79j21U+hPTxlxbt4n7hVV+mmVRXvwSYhSqonYzq2IFEWGB7msDgZ0BYVSPIN50JBy1W
	 ezSohHq5Sahq+STcP++4Bh2ZAs0eEu3JaFWrNwr/lcsDKoHPJlBWdzUUoOrPfbD44yP+1
	 uMlQM40lY/phk1dCDnsWZ991EULDSRXrWVNDRdFbBjgOrf1IAUGQYb+S//tTUJiLpixUy
	 VrL0srJDQi3yWs+AkcWarVT9lZV86TRJUeVDb++VeHsgCKs0Fu1e/qBU54XmSdHiiTaLT
	 TEtwHplbEFA2dO7oL2zdxLgNnG/aIPQs4l/5MLlzmM2r/L4yr8qPnZU/NqBN1qFzKhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=;
	b=0xVWDd5uOhVnxsF93jN6tO47alL1B31D0tirEjx5GBBSoQu0z3X1Lw66wqLbswRWqJOI
	 bKXgvynkSpLHlrYNFOVoN+wkCFg+58AyeIw33qk+wk55WAhSjVAf+nnynvUb/KLArmykC
	 YYV93xQNkBSecmBt8xvH/ReIYQAn8udDo1GH49PyNzAs+3QaAEhhp6KPDpGzozLpVXH4y
	 VOZKt1HZbv4eZXDmoqgr0lGjh+zE4VBmbM1bE/OaQDEh0H+daZIR182EKD59D1CQRteWn
	 nUIZ/dNko4bthQGgBa4aaoq/oyNoknriiZCLvxcYCBzJQNtjUQCN34uDtxjhh8FxADQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZVbGN+n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hf2Xh3zh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BF13606A327
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 14:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BF13606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZVbGN+n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hf2Xh3zh
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHZrC2686226
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 14:28:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=; b=cZVbGN+nyR5QZceM
	atUrqJg8qsKoTASe/LOnOtkSYLZYHnGan6TvqjAPBOOFQkAJJX7KSCghazzlmqY7
	emYO+nUKgf6Z3oLDtaIFA68y/uXieGLoS5s4FodesfmrL8pyYGCRVuy3r+O6ZYHa
	r5SzKu/3gVmj3/W08kd9UI3NimLJR+G1Oe7ttsdToUfBhvdYPAteGhjvz3AfW35l
	J38X3w8nvu2U7pzbH1mpuPoR3YH8McLlRN9S0qHlUIUu0IfW/WEUxsMbVaBKIOg6
	Meg8C8kRFV5Lwrbb4iQ314AGHU5qVy2sTYdhqREv4Pt5W6XlsYosi2jJAL69FmEk
	Gj5Zew==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cr1fd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 14:28:05 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1210f6638so164456e0c.0
        for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 06:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431284; x=1798036084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=;
        b=Hf2Xh3zhm5A4R3WdEvsneQGL8iiSg413BKRxe+6kN8lOCTjHEQyY2sNYIZYg+8aHU/
         wtU7968NWdGF7mlX/CMK2eP7BkgqxGnIbSsO1tFgl8bPucgLi8KO52PyAAQVecEMO8Cq
         xSDHsm8Kvz5l+VuJ7tf8LHIwgOtBy9iffPvCOflCFZpYC8ATkx/ZqyPCa+ySCyrGk9QS
         jUIk2QhdhILRvpjrH3H9Py3O+1L6zzzHxrzBszypSApTdRdRdKeXnQOCofZAvxNfV9xy
         LNSm8nHkaxUXHPIe+Xjv2jqs8xJQFXqv/8tbNwn9+JBTRevn00PQwS8R1WibhXtFbOEq
         XQCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431284; x=1798036084;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OZutSa/4Bofi7ks6eQD3J8I65WhI6iSjFPun50pgD4=;
        b=xinezZD3yo0ULsrua2b1jSmY21MI06LR5Kk4JYf2lNuoPxVCbrm1XitttO9xYJZylg
         6I6fNeIES64nLiNNpxOfLQfPprhyVuBeke9l+65O/7knYQZSr72aQDZkPRt4fYAJ6N2u
         PzkYLtAcgEOZjd1wB/crZ9iZk7NuXuGiOdE+ntgd5za1eklDeWYhtIIWGC1k2W0kp3Ua
         5eKkG3AzMDkktSzwe4XT8GhZlSrmNJk4ZvQcCBqZmd32MDz5aTcBGBueD6bw9GUXzBW4
         3b6SY9IgmBLln4ggsMhOM4l7bEhhucP34evkxZJ+sH3Fgpqt+VbgyoySjxIBOyuMoPqx
         HgPA==
X-Forwarded-Encrypted: i=1; AL+hErECMht4aGCWuj8reofileXHn3oWFicrIT9SlO6IZafsaEbr+AOVoLi9u+3CIpkQe1e6foZZGpbAgrur4xCuTVq/@vger.kernel.org
X-Gm-Message-State: AB4q+uHQeNLOiFmlDiEsg0KunJhjs8Garw2EvR4AtvDSKvtwfP/TWMqO
	xWZbZExd72QoR0YU4JJaFX2x+jyjt67xBY4oKvUVUrTH6XPOGghHRawItzOwwy5RGPoJiIm6JR9
	5L8LdMIijGXS2/M4IoTth2jPGhopOG/08YMUsBk675pN5bnZJWdgonBrUHyKcnYO+b9GuKWZf
X-Gm-Gg: AZFdTZc8Qrxgm8j32aESbdailiY+LO3RAJsIJtkY3MTyfrtZbeHuWQW+R0OqdjAY0Y0
	CfXE68paGa+49GNp5XIehNAYE6VQUO3bn+XQ4ANHKyHpDDvRYqJotOQPOWsnkgzz4MUyBgK9R3D
	oFJJkLN5QkbsoIOwwsFUNmePntPtydXXCFLWKe8HHnk/6/+lfNZrCNDW5WkWv7rfsaIGZbdnthc
	lYEgUhKW/OyapmsdK8u/RUhnioWM5IOlD9/E0D7QQZSqApipZQA1q1jknbjq9K9PAYGVOiaD+z9
	0yuseLOEWDa63wIQnye45cAzmYTDn6KJ4As7+XHZnu1PNrNEVF1ZRn/TgN04pKQES7yELM6rDa7
	XD59FXKnFN/Y6ZNb5Zqb9O8DREpoYPiVig7OBKHn/u2iU9Og62hNqGsqlSrwpmkgVwdMy21wW6u
	dO+5Ej1A==
X-Received: by 2002:a05:6122:489c:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f1ab3de103mr1947157e0c.1.1797431284335;
        Wed, 16 Dec 2026 06:28:04 -0800 (PST)
X-Received: by 2002:a05:6122:489c:b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5f1ab3de103mr1947098e0c.1.1797431283838;
        Wed, 16 Dec 2026 06:28:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90714sm84111366b.13.2026.12.16.06.28.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:28:02 -0800 (PST)
Message-ID: <ea2004a7-4c8e-48e6-b967-48f1f36d8ac4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:27:59 +0100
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
Subject: Re: [PATCH 1/2] remoteproc: qcom_wcnss: Request the MX and PX
 regulators on pronto-v1/v2
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Val Packett
 <val@packett.cool>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Luca Weiss <luca.weiss@fairphone.com>, stable@vger.kernel.org
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-1-dff86afc652f@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-pronto-v1-send-v1-1-dff86afc652f@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b229ff5 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Knk3v0qlAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CGHat5Dru42spuiElNQA:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXz3owu6taKMVT
 3d3WtLTVorJu0R41lvliT7Orb6YCIKv7GZ9UE+dGiAfDMaKoUrKw2S12dYsHmz/wy0lpWsDf3Tx
 csh6amK8SafS9RzGMyij2QvNdBHEo6o=
X-Proofpoint-ORIG-GUID: twaF5LcO2CNbqda4IzN8xKmrfUkyAwO0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXwMVQhoQT06bf
 +/uVGxm52ak68K04Bp+rhycMtbw8FtxsQdd7g/T8Nyu1FeFDwU05lFih9w/n6m9Sm7VRgJAMzsB
 NgKx0H63SitC06V2h+1zzqomca2AcwAoas0F2Qp8X13yc+s0G2IiiuvIyRRpTJA9pejjDWhxEUC
 okXaPX/7fz4L8rFpFNFzxPQ2vcraMWMc1fDtWfkzlxdmEATRafnxJak39UYid1hRhwObVKOAcJv
 vcE0kyhrk0Cj+tA+oLHFdZkhezRP3MiJ1vrW51xOFOmTkD5OvQ1teo860AlE0cMgiSldUroXwjk
 VbpFbvvEmzeJABk6aBDqElw/MHYx2xH8U74JDx3Pk0bzzoTkJhvJdDM1T40ajNYHXCG99kgXmNp
 YNTVWTYffBk4Iyqch1gPd1U9y6pi8NizTRDwpv9HHIBKy11sRPyPQIiDYHZbkrY5uc+oNtCdv7e
 CMgiyF3GIhLeRElXmUw==
X-Proofpoint-GUID: twaF5LcO2CNbqda4IzN8xKmrfUkyAwO0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160057

On 12/2/26 2:49 PM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The pronto-v3 check added by commit 3dbc90b9c22e ("remoteproc:
> qcom_wcnss: Fix handling the lack of PD regulators in v3") compares the
> number of power domain names with num_vregs, which counts only the
> non-PD regulators. On pronto-v1/v2 that is 2 >= 1, so the PD regulators
> are skipped there too: the driver requests only the first entry,
> "vddcx" (a dummy when CX is a power domain), and never votes VDD_MX or
> VDD_PX.
> 
> Only skip when the vregs list has no PD regulators. Reverting that commit
> would bring back the pronto-v3 out-of-bounds read it fixed.
> 
> Fixes: 3dbc90b9c22e ("remoteproc: qcom_wcnss: Fix handling the lack of PD regulators in v3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
