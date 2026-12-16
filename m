Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425838;
	b=pADxezKGL/z+qCFkT/Nt4px0BWomOVfL5Vtwgv5YNLxe4pI/hV3t/yNCUcVeACdhaOC4
	 z5q5x8X4vXYgDKX/2CNb+DxWP2UwPSqG1t8mQY/BCPjZj2hFOm+5+nALC7OuWTJV0+RuS
	 ogPw2a3RYAbH/PFAvyptdHsuu2LqWfBNREifYu8U0O7FAfouWl28vxrDZijWLJUjZUkoZ
	 BCrScBwEbDFOs1eDSwI2PQfrqAwV2ueG/+TXelezVhQ9zhYRYley8dqW3py6NptVSvmL3
	 0+qTXQbOx91pYH7LEH0jnb0Tw8kK9jl1AObzs0+pvEOUOmZZ0FxSnqT4w9NFfb9fudA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=;
	b=4x+Dok3YqHas91Xn3JwgTTVMIMW431SDLk2onOQRGhmMwqdkJNqbBp35xCT8u4TQvKeU
	 vtXcxnkq2YFtQLfVvjD/xQ561m6Hvyt7XuP5EKUS0+xDgcmNBHE8IzIpBLGYCcMS8ZWzW
	 U3xC8fHGK2ByALWwUduP/iJA0gZANbmnEsBTqJ0orqhl5TuvPUEqCDbO32UKEEl+/A5Jf
	 60K9Y5X1e7i0DBg75VGLm6i9EQTD54NF+Y9tlrTmunlkVekV8CZ0DWR/FkTFdAceh5pQS
	 17RUL4zTvD1qbsskOELTV1o4aelhHlTwCk/NQy+7IS9Am6hDFRH9nPZZWzdeTYVvFSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EQf/6wQe";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aVd35G8J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E10606A324
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 12:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E10606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EQf/6wQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aVd35G8J
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEUa3506338
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 12:57:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=; b=EQf/6wQeu9YzuThf
	WGSi+SthzWR11jb7jsxKr4Oqw2snzBgOFiMCQ7Z3fI4ooBkX4jb2J8OdEn9aGYby
	iIAQgyPBzfau8Y7zLubEzRaAAexM/0HstXuFUjZNzyMRaP94lWGEwEgqsNhncrMe
	zd+3ffL621U9kbdRu90h6lDGsYuXNCBKp4jZj7H3HLxBEqj434PzorhfA8/Qmj79
	Yw/71APS4lTn/Ixu4DaTavS+vHQI5khB4TEFtLZW9uR50rK6UKdB2ad/Y++EaENv
	OTfDAbHNUpqvi2pR+D3zc83tDpYVqF1JpGMw8euaYXt75x3yJ1v1aPaNNqRdEV2z
	1z0ZlQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7u19y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 12:57:17 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8072fc6so1480281cf.2
        for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 04:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425837; x=1798030637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=;
        b=aVd35G8JW9VnepHx1g4hMnydlRVDGYq6JgcsWqC089DSc+AAsBJUuSZA3qd1szMlwC
         aSQsdHphVC6Sk9FollKdEhTMMYDQkXinmL4pjyWdUWqVywnb8pERVHtaWToPzHGZe07t
         +t/ZIfXBdXA92cpI+lV9XGOBVLmnND6gtUidNcD1CctnHBu1pOaPl3DErgYamG/SABZ7
         Qexd+a3EFYh5h9W6gXrj0t0Wrwqbtv3CUbcKpeP0yDZDzevQJhvOZYrwAEyZ2oCLOC2E
         2dnW7DvZ4p4yObmli5RP/rgErMcPpp0Rt1uRofqik1J4yCH39eQtrHsyPyeomZ1Lkm1R
         X0PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425837; x=1798030637;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0WJ+43jYy4S8EkdslIQnkOICEBKYgWj/77oBvUaxuw=;
        b=DsW46uP+iXbfHvm/QiuxpO3hIIVv9yBTql0oI+dbmaGQl7ZEM0WIZRJ7UgZ4sXUDyx
         pIcHMONjIvz2iOj+HQo4Z+zx4xEsJVqT/0T4zifT9QcvQRmuIf3vSFYwmMHIKANyufQJ
         q6K7LUaGkXftgVDU+hej7idwqrztMYcVF1jGXsM5m1Cj+TKDf2kE8ifX1ZNATrSyuVLm
         IWYe+aEgLqbGq416vaDbkkG4VtKRSI5EPFYqVgMkdtuQA0HdLRQdhHsYk+AipjMRLPlN
         0dMJ568ZJiAFwxR6n6mUjq4kCYZvjRFWhbEoVeLh8yDdrIuICxvDS8K1P5k5oAD2qYiI
         s10g==
X-Forwarded-Encrypted: i=1; AL+hErHnyUbTd3go5hLzRgOHl/Blga+sNl/lhoHR+n2mkJOH2pkfvyzaalZuPPVwWTcIRCLVvhBuajrKUVL9xprmLlB0@vger.kernel.org
X-Gm-Message-State: AB4q+uGj+xFwxFq4ZdjCk8c4MK7jBL7dvkrCRRZ3W3yOaZ9eYBYgBlud
	l13fD/P1C+IbvbUGM+monxWDmUtWGFk/S0zAd+sCSxUPZeh2zbbJMJzv2wh8CGtP9uPCawu2vHS
	yA2Z0J+0gmSn/7F4NBNkym8/d3b/yIkDOnd4LEHm1fETlLIuSCdnwopCWKV4cyadHA8hR9uri
X-Gm-Gg: AZFdTZctzd1YMZiTfBmDhl0lFqKGvgo5T9sqwQTBcyPihO5kiSkjO5gLPeqqRWOl1rI
	F9M1pnvBUDRTFV+OmxESI1V+n7cylHhTzjIboLeoYIbfEo+W7Vr4fghTv9mH78ZstvlLU74Brg3
	+Kth8V+lKt37nkYPuDsmaD9YmyQ/02F1MQ9+i8HrlwXqXchW2m07OfkUsCxn//ql3IM8VPLyaIv
	b8nS79aiLq21agWV4d8mytxY6ZQCspT7CXxHRjyRhZkN6d8EUfYZs2+0+PtWiC3qN7kw+mEG2X5
	E+I8cnEMO9MADgBFSMDrX+KXQg194mzazcted3BKqJBDcBDGunoB+tLReUwyZNXDFTks/QAyxOS
	zbyZwurbNTpl/bwbCaoJsczYiXC5BAQxa8+UJpKhelxsWHFkw/WhJmZhjFWBx8hS+w2QpKnkSZL
	1P4nTsbg==
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr43909291cf.3.1797425836562;
        Wed, 16 Dec 2026 04:57:16 -0800 (PST)
X-Received: by 2002:ac8:140f:0:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-5603dda30dfmr43908751cf.3.1797425835924;
        Wed, 16 Dec 2026 04:57:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1a2csm75544266b.36.2026.12.16.04.57.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:57:15 -0800 (PST)
Message-ID: <1f9b4fba-d815-4641-ac3e-8fcc0ad8ff6e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:57:11 +0100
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
Subject: Re: [PATCH 2/2] ARM: dts: qcom: msm8974: Use pronto-v1 for the WCNSS
 remoteproc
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
        Luca Weiss <luca.weiss@fairphone.com>
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX3coZbS3dwDVb
 YI1mOTMk2I1lqkZsUAQWMAOcx8odwQbsZ5xoOnxkuttbkw2H1R4yckP/KZvJIDAh+6yajJBEZ+G
 N4z59CqpAODqB30dgAArcvWZv+LiMjBbZe2F/DYZW8IhiXl3V2i4aY7uZRovstCiHMn9qZly3jK
 k8mo9SlR7wF7fT6GH0js0IjBj0Gt6w11oa9pWGX0P3u8NXd58bpjF7xvcfqvGDY8kWa4XqQKaKk
 c8JmYVWFUKd8a6SghbRMVrWFNQ7t/g1DdvRFpbZ9bt6MZGp5wdnjyl1+j3R/Kmn4THbfHxbLE3f
 Rm3s2Q+JGH2wyGoWuPbNpQQPKsp5V0KCRvqZAR8FHAO6dYZN9zUZpivxmB26O6Xx/AW4IaSR2IN
 E+ecsUD5UQhHD/BXftLEXzcKrPGrCveH7Ku4c7lP17c2x9x9C40egNfiHmxcih1mH3txJTP+D3g
 wjSzTy1Kj/jZcATrAuA==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b228aad cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NEAV23lmAAAA:8 a=Knk3v0qlAAAA:8 a=dlmhaOwlAAAA:8 a=EUspDBNiAAAA:8
 a=QV5Qga-_acwlNs7XDmoA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=L2g3GqtBoyQv0ocsUjqh:22 a=y4cfut4LVr_MrANMpYTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfXzuohoXme3TnS
 QWTovnoaxKPTi/fve5BmGlQjIv2B0kpPOBed1boVR7XGJv9VyZBalKX9fYUzLSPwS56zcbeHqHF
 5e0ZrEaF2SM2a679KEOuHa/V6X+O/tc=
X-Proofpoint-ORIG-GUID: Kh8eUNCrA53XAzr1P9bVSnpR4VuoESgt
X-Proofpoint-GUID: Kh8eUNCrA53XAzr1P9bVSnpR4VuoESgt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051

On 12/2/26 2:49 PM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The pronto-v2 data asks VDD_MX for a fixed 1.2875 V, the msm8916 value.
> msm8974 boards cap pm8841_s1 at 1.05 V, so the vote fails with
> "s1: unsupportable voltage range: 1287500-1050000uV".
> 
> The downstream msm8974 kernel asks 0.95-1.15 V, which is the pronto-v1
> data. The two entries differ in nothing else. Changing the pronto-v2 data
> instead would break older msm8916 DTs, which give it a real MX regulator.
> 
> Fixes: c7c0edecfba8 ("ARM: dts: msm8974: Introduce the wcnss remoteproc node")
> Reported-by: Luca Weiss <luca@lucaweiss.eu>
> Closes: https://github.com/msm8974-mainline/linux/issues/15
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
