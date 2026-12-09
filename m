Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807440;
	b=jCH9ourvitOF3cCTY78jq2TrQKD8qIwyeXRRphRATARBvInf+zpU3hD8/Kb+HmyAl3VC
	 T+xl+ubbZlPiXDoQn0a8dNKOfTA+2gBo2pvOMHFwwswxDZYUr6BJUFPJ7HLeCpxQSKA6L
	 8DFVeLm6AKD1GqaFQFHvM+2bCnt5cHlg4WL8hmVYVJS8U64JX+uFIrY32Hvxn8p6MU6Ne
	 gDRcdnleVLUjoczc85u2kYn80IoEjQNI9rPoL1Q8qzWfJSw7D0sbZbusN6JgIIQQDaWNQ
	 ScFDQukKCz5a9b4Uud7uDTgsdTabB80TnFyJc6frZW0uhx1WV4zbsp8L9JNi36esWiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=;
	b=bIeddjGFPCXymdNtKtY1QZZb2CxrURupl8tWbCfI8gBhVv6UeOlMryHuBNxm76fxJSV8
	 W8d7ZaG7JdvU9WMK02pLpUE5IZ/dOe0x1GntYtlQrSVSISadsBsLhyUR3L7GyNGK0sCEC
	 2j9/plB04cayrAz2zaG8tPmSZuNQdtH2s5Wt3EOzLwdTrZCkOKbhNTYZjX3NAm0zC1E0J
	 b4j5K6ZwibmpIUSrBicCs8rTArtXkIuyhndiMqbvNvqkmqE7LVRy+2BMuabntAMaw/YX/
	 ZHR8/RGD5Sl5q1xuo5iPEd0Iy6/KX5eyYp0Tw3toYiq3K7pv89coOmqtznHlvysZsiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xp2Bt4k9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4FrDTf2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C89606A682
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 09:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C89606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xp2Bt4k9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4FrDTf2
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97auEK2697889
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 09:10:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=; b=Xp2Bt4k9jpHnrKMC
	BfevGEU4q27xZ0ZPVS+FtRwR4QMIxL9YzgCN5FugfaCyiV9HRfNZ7kXSQ3HP5yrL
	jlJBzKenl7sxojWzV3hZ6YJD3r4vGm+nv260w004JB8/lcN3a5B2YVHjEyEtjT+O
	Rug89HLy1ZVMkxkCGWmQ1cb+eFUvLvm10PXRP0jesa48CqouMKoGO2bLd229ysDC
	VxEF+hRB0IbykWOCzu6OYab/T0snJtySvvC47x74H/B265DSagT8xJbpW0XwJwP1
	xOBRuTF1LiDHlFEt2Ei0867GLb16FtGShE6/vKpUY6gWAcxLAMIQ3iYP77G/hBeG
	K8Wp2g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rpr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 09:10:38 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc6fc65ebso1396421cf.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 01:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796807438; x=1797412238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=;
        b=C4FrDTf2/xgb8dd9tyc1NGJeE2O0lXzxEpVPI1KBfTLK0qXFQpiS4Jm5xBJfc9yi1S
         14rJ3//jdmlvxs77v0Kb/RB+29lUNAEWglo6ZLNWt4EYXAWdgH6JbMM5F3FOh27EZFK+
         uJxSKmVoSFSN8LWwjJ1HxIUNUTUnWdlaglnHRUohThfYYtK8RJ8hHX+KXAGTa+sLPay+
         REjaLwJM2pd/etuuL6lsjGpMK+tHhMFJerYY5LBJfFf9nWQ9w8FuvFx2l5uFIdOWRHfP
         PIPVGF2VbH6Gr9DF691UxDUuqblpHPYCkVSMPE8qzntJjIcemnowKDw2YJtGxhXFUgbT
         Kypg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807438; x=1797412238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=;
        b=p+56MspZhQeRreslAFWWdLQyBGskUUVfKzQRA2D4I7Ap+HxP8dDnYZv1iOJCYQlWsW
         Q6Zj1F3xsEAEPBwikJXZFbbqPXa7EXCULExZ6xLSvD3hqotDKO457rLkHX1yu1Kx9ytJ
         EsuiVaLegZAkTUIufLIOo/H1Bgh8/JNQLdXwCfbcmvNHK2Z2Q2JIDFapqOdVwe1wprD5
         5Tn1KkIIwZTO0WwFpV7sUB0jQ/Aol0g47sDOOD5Y5Dt/VxqE2BqEVdL4Xn9pf8pSug0i
         I+Ey7yNDH/SDFu87z3nSmRmJTQltrWcYueh6xFuZoqz1tHTtSSXHox7Q792Bg3FmxHS9
         ay1Q==
X-Forwarded-Encrypted: i=1; AL+hErFgj8zgHEGBun2jfXAuLVeD/O2ktD+AvfGza5cAd3erryAqM3Tp1jwU2BytuofBSof8p6SZ/Y6NWS4BCyMdmgal@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ec9euGkUM+X/vtCr8BQWSdY/oAGIF0CjhUxRd2ZMOlkdOQVjx
	49bWZhCaVrrtA0iB2p4xXS7Fq2ZA/zWjyDAJ+9N+J0GUHkOufJ4GJqcKKfGQe9BYOnoocwQuW2K
	S41RzXIpDSxAMLAr/1m9q3OvuaypKJGPvUudQgYV8jJ22syQJ9jmTwUxmBbqNdS9wiD6czM0N
X-Gm-Gg: AZFdTZdguCrL8/mHc/L2F6PJt2fKCepjEpak1qC0JstIhJ1tbevavMXtBf4DMnnxNMu
	q0c60VLSi/jNe17M4jQUggUi7QZ5Y7IwvRk1T7JPzbRxjszUWjUonTonD+RDwTknuYcOMP0mtWk
	Sl2ZAoOMDei39E7kktxSHnBUO2dmwPBEVogLgt6HfgoBV1MnwHANSHwBl1C0+N2MH+hturah+Gy
	n37UoTpeWszi/3Xgj7LeFbZcMH0HdJrgvYzI3Wi1NTqFqImuR0CBR5HO2+jENP28YcmafqXP3kG
	Yq5SA1tkMzkD8XJaEzAN+rFb7f2vuDrZH8a51Geu6LEvYp3NYkoL7yBkzuOD/nX5cN2TQlvr/J8
	ua/IxZjdYYYVoezXTdsrGyerBPKRiIU7qAj4Gj62O0SA+XnFM8sRdtEPJsNUEu3YpYKdHIg==
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7380411cf.3.1796807438415;
        Wed, 09 Dec 2026 01:10:38 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7379861cf.3.1796807437621;
        Wed, 09 Dec 2026 01:10:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70d5sm60717566b.23.2026.12.09.01.10.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:10:36 -0800 (PST)
Message-ID: <dae1e4b3-4e07-4b9e-b718-b5220212e6ca@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:10:33 +0100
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
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
To: fabricioakio@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <lumag@kernel.org>,
        Martin Botka <martin.botka1@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>
References: <20261125-sdm660-adsp-proxy-rail-v1-0-b91784c69623@gmail.com>
 <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: DkMHI34GD4HIfutqnkJ9IyTxKo2pQCOf
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b191b0f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=JrArOcoNHQKtsS5ItqMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX6443Dno9aiPD
 W0jkkpBQzZeMJNw+5Ym+XecLS1bRvcCmdl67UJnw8wxGLyoNc65DjkIJmKFGReKV83DbUYAQaJW
 S4meNto6FaZG+QRS+27SCfsT44DnFvY=
X-Proofpoint-ORIG-GUID: DkMHI34GD4HIfutqnkJ9IyTxKo2pQCOf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX6JHJ5URWkOwK
 CprP5PMW0L/b8m/DUVHQEyIe7yUwf1uUWFkxDb0hNXCAQVAJeuvk9b334xXMPfkAFYcdxpdq/t8
 it+z1lQ2Sm/tK1VAqWaRV4St/NYq1tXAx48pm3S5mqR2n1r4gwWj0kBnnazXWnwtIbU95TA6XpD
 58tb6mYTPwSDU1UcTUJi8l/ftV2oRUagkmBl/MG9wVultHrVug4d31l34Xs/oAnGJS4YRp5tbXI
 i4B8TCUz1gQwKatHqj+1TVExU7UM1bvEZjbEDhb431lp5O3l/VOWvdeXIm4vLw/gOBZRwEC74os
 kiU64hY92xQ5pk8YueUGwvqleF/wZr/unCT3lDRz22OqCjhwWl7fneEmPVDKL6qPw4nevxokb+D
 4J0Uxm1I+jbal0b7A2W8joff/2vhpyTYFMf3+MG+0UFGEu/DZzqy9q06YNUfzB/mlr7yeVrOw16
 VRHlgNggujhTEpBc+ZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090033

On 11/26/26 3:20 AM, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> The SDM660 ADSP uses adsp_resource_init, which names no proxy power
> domain, so the driver votes no rail for the DSP while it boots. On an
> SDM630 phone the first start after boot succeeds without one; after a
> stop, every later start times out waiting for the DSP.
> 
> Use msm8996_adsp_resource, which differs only in voting the "cx" power
> domain until the DSP signals handover.
> 
> Fixes: a0a77028c85a ("remoteproc: q6v5_pas: Add sdm660 ADSP PIL compatible")
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
