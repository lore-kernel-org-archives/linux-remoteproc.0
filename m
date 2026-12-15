Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329913;
	b=lELC7GAa4AqhV72TEb2hPyU5jWd2ap7DNeRfypNACYj6TeEMSrVZykiHi6jWXV6xb+GA
	 Jy/gFux2+DvIgCMx8AMF7wUMqLCEdz8FQARtFkkWqJjU+MIkhcTH778b/O6jNsrzpRbPq
	 XSYyu95VQUMbBsgzb8P5/GM326YmU+YcmZjGLpowJiVkxpmGHD6M43PbLjw5xvJ1AeC2P
	 VTeROeXWNuj1yVJUyYzc84/kZnOFjj/z1+gvEaLQI0MNT+vbFpQIidkmuUsh8SuFCP+ou
	 oIowI3fcFIR0KjM+NK54iA8pTTRL7lM93pHkjErtiq5VS0GXTbtGT8WhHLjHVYuGzeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LuJsYi0EjWcdQwlLCuxSHeSp8hmc6HUSQiUmhBYKrOg=;
	b=Ac+ul2ux4IhOqgO7q6aqr/z93PfuLLQywVhlRFMpPB4ldBAYvPPjwLZU1UP41CTtY9aD
	 5ZNHwJQL/CAws/vwFGy0xfKIy5Efuylt4dKy+rSRh/9DZZs91ciArKBFflLtjEuFLJcFX
	 ypH7wqygsPMDzgcMhtVFs45R/9kzETZxbEj8YZIY7/zjxqabrKSeZpcIpqkCFqTCM4ySG
	 jfcDVKbfkx6We+F80viz+KeHBGcl4S4mkC3flCw6lNGWU9UQKiHAUgK44D7EN5bWxvchx
	 cNrbD6iECCiBiLrDWOop9mbm5zYIk1rFz5d4qG1FFq+7k2F3SaI4ruvUHuyQDgJmMFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErUGq3ba;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M7gxSTgL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7AC606A326
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 10:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7AC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ErUGq3ba;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M7gxSTgL
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2mt2433795
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 10:18:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LuJsYi0EjWcdQwlLCuxSHeSp8hmc6HUSQiUmhBYKrOg=; b=ErUGq3ba0v+poNtu
	gaHcfwNrghRJOSkaa4LQKrSg67i+7dl8eykhK/SoTIafeQgQMNDqQv7qvAW5NWLd
	Zy3uifoXNgeyjNsam6GoH3J81Dh1ux4QgkIumuouxHbUNxdtOegZnLKksda4MvC2
	hJjQ0tpvEUxOM3+claprDgVDBOnd4M5MqQ0gZC2gtNpjyuU+XeD2SihM+n8falKj
	AtXOgkHPfuvs51jF6P0pIwmnPu+8BlQHTwUSxxH2LFfPHtg67lwTNCyIYA4FxI3j
	ShZ26xzmwenaZ4yV8HjQF3kGe04Ihf9Oq24SBNOX0yFNx8sPOnEoTweQZm/4QQR+
	pmzPug==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0rxt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 10:18:31 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1447041cf.0
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 02:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329911; x=1797934711; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuJsYi0EjWcdQwlLCuxSHeSp8hmc6HUSQiUmhBYKrOg=;
        b=M7gxSTgLsnflPDOx8aayZkudMvvhUsDdMaLK1o1mDTZP1V1e0Vc8rC9WDZdj7ol+66
         1fzgrGPt9D006aDXT2bYaeqivElwq99xhUS5L3KAI/YytXkao7ejm8NFlTqvlIf/GTmI
         rYephBkqCy7aGGwetuznLe5uqOPyqBweh2Jm9hNyz3UrLzM6pFzRVYcwLJwddri3pasf
         uurftrwzeFy4lsMNW2UY3H1Nkq1yDcVInOtBljXDVOqbB9GykPZewTafty4SUH6iDwF6
         EY7zGrUeZLnsbB+9VP1dgcUnUKryNDOFllk7KlWYREiuzA41WnoznVnU+ZAtjKHlxGUJ
         e0JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329911; x=1797934711;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuJsYi0EjWcdQwlLCuxSHeSp8hmc6HUSQiUmhBYKrOg=;
        b=2pIEB2AbCpkdpW9dSrG4v7dNYMUfgkrpFruXcNEKRybq1MWDTA8A+qj89JvDGgMuQI
         P1MrvvhPcukBL4QJJhDJlBZVg+8kxJvWWa1LKajK25xH4SFUvvpbeZ2PkkJq6Za1fCPv
         41UClCERXqVMB+SrDD4aicyoZl6nc+IwxQ+E7h76Mno9xmmfp9eBZRNEqnRT3XMLW+Od
         Nw2huSHq41qnriUwzKOpYTNY4AmnoW5slL1pXqc1xHNE0muQAXHRPJmenRA+SdTrLzL2
         OCBIzxRDwJ9IBHOufDYZ6/x/cZqDoZLF+ZdcIyxarmeabJluk6U15Omib03xEKNYRNbz
         MIHQ==
X-Forwarded-Encrypted: i=1; AL+hErEi7Y25oTlJZqMhAcUXfnRKQvuCumPUWCr6AMrcGzjra1weto7uLJf0y4bC2a683SDGhoXZiMCNf8Mp/u/Pdc2d@vger.kernel.org
X-Gm-Message-State: APuU4Z/XwA8HEzdxfqZoFUFm0YRe8dESkvIUMs/YayJHUDeWZahHWT4h
	kqcOrnJclHKlqWbptzWeEsOl9+zw/ScgpcR2C2s4PyloK8nBG6HhGmljoSR/Xl6p9J+VSLWgwNZ
	gMRW8ijopOZK6yI0u2l4C5qFFaYNlYC3RqEqn9JQLY23/cuQtA0IolPs3KH5Zg9IlLCw/fTyJ
X-Gm-Gg: AZFdTZf0LhHZ8oqM2F9OMslAWh6fmP41lrMGb9BLXhxavLUIoqXTY7YuPyDwIuAT56y
	77fcdY2PqrbbI/N4j6FO6sAkzyy3Z0QoHWvpW+TN7xW4YWH0FLXii/X0QQIMB5wmgGeiqsTSGFR
	5bWo9Kl/GMScg0YUaSwnH9L5Uo1qIRNlSAd2S4faVh5fj0qjGgZS+Hnafe3U5v7ck3bqvlhVq1a
	KzOhnDyYjkZVE57FhZoQaU26ZSJZG749LBvfMWR+/H/3lnPUtF1qjxU1YaJPXz2CSnlvhYiou2x
	Yi6Vopv/1kW7+6S0Lf6RW1FJThLSX9aAPeZcbGEf88gInvtiE3wcq3RbZHiIk3umtAbDUF4NPpN
	ezGYL3/ltv0ucfYMyeCaVtWta8HXSUchMWghHglStPlOLiiJePq8L03mjrrQgMepO74l/Vfw=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr26140441cf.2.1797329910766;
        Tue, 15 Dec 2026 02:18:30 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr26140081cf.2.1797329910162;
        Tue, 15 Dec 2026 02:18:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d4799sm41220666b.76.2026.12.15.02.18.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:18:29 -0800 (PST)
Message-ID: <47eae26b-71e8-4d13-a0e7-5dfc1a394362@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:18:27 +0100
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
Subject: Re: [PATCH v2 3/3] remoteproc: qcom: pas: Add Camano CDSP support
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
 <20261214-camano-remoteproc-v2-3-a04dc8dc8d0f@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-remoteproc-v2-3-a04dc8dc8d0f@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXwQwrOgtIzxpo
 s7RwiBbS8PITp8Dhy8mKw2YUMB/DfLPDJ98qtR24sidDeQ3KQwkMnt0WcVDF6LtK533Qm+ejvLw
 nK2XXj3DsKUtxL2RLBM5zr5DjKSwXGY=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b2113f7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=-GDVGII9v2KZbLdfg9cA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: PA1jbyVU0PeY8LnJMeqsmol7WT9ELGTs
X-Proofpoint-GUID: PA1jbyVU0PeY8LnJMeqsmol7WT9ELGTs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXwDKBY7NVa8SW
 J3yz12bXBs8BMajh6Jcd39/VvEn6p71UUenE3gg7zQ2a8owg8ZtdO1L1DqIUs6sXMNjVRRPYMlV
 rd/Tc60q+bCijvVHgmEhorxPANEetRdb2aXv/KA+wDIhCnfzHY1xUOw9zLjnYWQWzA7U/L3omd/
 iLWIQS4KMOx4p8hUFUnLHQcaCznzeCR0UfMvsNB2AsbFYYfBarSxhzvgOcH7H0hIYcXSPwNuY+W
 i/+AUApf1Rq/erpkRmUJAKXQtgOdZ2AdOb7V9AfqxzWWv6XXpoG4Unzdw/ioqtfCziBOWQPJXqi
 WXPBXfzN95aHdNAwSOAl5uDCFLswaInzVHLZfpqM98GggLTSayk1gK32E3L1W2mdHIzflff77og
 y6JlkEJNCQyoY4qLVC9QhlMceAhoysZqXBfyTm05YD9u7p1mnqt1bdwWbaAjjDjqNlJlIARRHGU
 Uik3g1CW3cugyZPYvKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040

On 12/14/26 7:45 PM, Aditya Choudhury wrote:
> Add dedicated driver data for the Camano CDSP remote processor. It looks
> the same as for Milos, except Camano uses the MXC power domain instead of
> MX. Tie the new driver data to the Camano specific compatible.
> 
> The ADSP, MPSS and WPSS fall back to the SM8550 and Milos compatibles and
> need no entries here.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
