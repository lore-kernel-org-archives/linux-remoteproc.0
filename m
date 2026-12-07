Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641522;
	b=s2UTIlLTJndVeG3IciAVw9eleBW3YxsYdJFQg3GuAEICBmo+nbWCAPygWYqGiAZ2Q4Nw
	 YZyfRFHgABrT+sTuIvoFiU49/Sf3BPW+xLGV8yf0mctsRAHljMTN6Cl1MklCy1sLJ9F4G
	 IrwTrEb7r4VRyLiF5dXv1rIlpuLv/5eqEpzl1Z5+9VpScrKMGvL+Q+0Q4SovYlkl5NCfx
	 wV8KyLN0Bm/Pv5nkncY9VjC4sSy+/p82uUFZ1T3D7LRZwhk3t9mEDgmrwg0D7hBmTQlZN
	 pbpCseQvGqHhQNhfWzNLfjK7k8mol/0VbPQ7PWkrYz13o+WfNA5l8BhOcZ+8OckrEUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qbjzSIQJoVQ+yvq32VAAImagHezuwzIqrwj21loLdpY=;
	b=uDM8cOxVJ9dEuqZP2b01VrNTh9l/FMKAd6HCUVoEELu2ZD+sdjzqt2MB+mctI4jG3E2+
	 Yokidz47ZACXRAJ+VqWyYpkADPCwqdsnBFpwIFXEJKLG7w5OEzqWa11YFuGN3AXiG5IYt
	 w4MC5Ue+woDUosEcxlpFe5BXzBpDCDic+WdtRWMVyWwZbm8hLict5jQFAJstHUv/eE2u+
	 sVmHpsBmer/cAjkqrsuWOMiYoDv/wYwaDr8PLo4BXsbbFiJbcK7iW2icUdgagF46yoTSP
	 2Xauf4CruwCIjeKfwtsomZtJHHEDlNTL3LcuwSCeCNRp2Tn7o3nDYQb/QHpOfDQ2a5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sc9FC8VJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AccmMy7S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05D7606A31F
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 11:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sc9FC8VJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AccmMy7S
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQEwr4162556
	for <linux-remoteproc@vger.kernel.org>; Mon, 7 Dec 2026 11:05:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qbjzSIQJoVQ+yvq32VAAImagHezuwzIqrwj21loLdpY=; b=Sc9FC8VJ7VpdSeGo
	Yg9VV6hWEKXW2c4g1spDwCuoibYFM18uc7L7OoHA3G6rV7g2NLHahUIjnw2vD/3T
	1gCr/Ik+nU1injZ8KeSgHLePcayqgvECgWJqVxRHTPoC3WsE3dSKDy/v10i08Jya
	O6YoPHfUjOoojZY1G2wIedXpPLcOlXkhXuRUYrYHf88z6sQ55mp1oM4UiQX0Ovxj
	4dX2xSuuvfRBSAZcDFPoHYh7OMpjk5L+C8uVqZRSlzBs1nRQdv/LyiepLmI/RtF9
	9GMpxUunsq0zwO6ErUD1G+usfJVMg4Idfh/u8BQgv+ZiJ5UjqRioPkMgvQBtGn8/
	1bJNRg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt076j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 11:05:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so5070107a91.2
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 03:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641519; x=1797246319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qbjzSIQJoVQ+yvq32VAAImagHezuwzIqrwj21loLdpY=;
        b=AccmMy7Szk5wKiB3lLOIXXxOrBenvhiaW1jb8uHKN5Obanih2gGu7FL1P0m14XY6h6
         ALpT0N3qYEEkw+V3P8PwxSwvHtBiQqdJGXks6dyJpnx/+7CJSXzU/2pNTkkJBQvORHwt
         e8C9rHJCtktW7ghI9F/ZGEpFVgATl58mdfxCe2gWyRG2LGyis12yZhDeV5Ji5CB8p/p3
         bcKrs/BdH3yHLWfSB22S3wKaMVNIWuym9pE7ClekB11LjxvcvK1Xm2huaKRtY2haLmvM
         v8Tm36Oar3BMOezcoOXk6MjX3Oec9NtMnTZn8BKzt0qexLuEYrGWxiba/iFTWfCCO28Y
         pi4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641519; x=1797246319;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbjzSIQJoVQ+yvq32VAAImagHezuwzIqrwj21loLdpY=;
        b=vurC57ShKVeesFrkO/wJBv8MmLufoVANVtb4uVRS2CfoXq36W3r78RxsywS6w8Btvl
         9aVvnTnkhxXwlTvBn79XDB1/gjIuZV+tzUazjvAsCAp/jhimNsx/rZOrjLw3aEFP8r7g
         ZordreRv8mKXOswrXtnPkWTbutSub+1r+EE79mqYFSNsbOp0LawwiW1NUKTyIyDxnorz
         R9eQZl8++Ku7uEUJ1G669QKxMhhXKn3A7tZuQ3eEj+kevNGhK1iaL7/cRV65s0grb69F
         ANmeF/PeIxxNsXNZdIsCIWEv6fGDbzhf1cPeJxpAwE5hj5/X+e9sfqcxd2k73zuuXNAM
         NNDA==
X-Forwarded-Encrypted: i=1; AL+hErFV9bCxjDhzx1ImR6dlz++IY4kYJrLpOG7aSm5xrDstlVheqhCcb9jMLaoRtatzkQexctNzkdEOHPFsWWq0PZe8@vger.kernel.org
X-Gm-Message-State: AB4q+uFpmOWB5IGIbf2tIfI9ZtcT7JpWKK+fCmk3z5CvdX8zZP63wxfU
	4nCvHvD0ENsZBPRIE5u5COEPOXtMtDj3FhELKcdvA4CvquGZU1izV/wdfFRYh4forIta2d/uiuo
	JwjflpMPfUDFa/IK+pgOw2BV85rzZ2+vJJ1ojiC96j25yJIvPkfIvpE8PddozJ0brgPgbCYDf
X-Gm-Gg: AZFdTZeYp+/FFmQkDHeN6mZtlkMzeCKmNn0F6F8WEGQUO4yzquPgc9hChoBdoVzKR6Q
	JgZtMn0hvoW6YWQl8o2eDm6wufWKtAjFvSMEz9abFx/UwUP0Na6WBhturJpgoR3bI4nLWXmrX0p
	t9KYoMEsA6gprhMzdhQECw/cQbFYHKpKHkcTZFYNP9oOa2idQJJiSjVLWX2fDe4i3Ul/ctGefQf
	WzMWe0WYoB5sGiIRywJMscDDc4FlxDt4RgUwGimGRcRD1UxJHK5HoTZTgqq1eBQMp1YqW5obLwG
	/Kz/n+Dn4NeqlzXjniemI4JQoAKazEPCiWDzLfK6vmcLYyx17k0sdQ3c0xl9cw/yvqjYOhv7tqN
	ZJRcw9PRoR1Ik/2l0Zls53YVtC2AUGNzh29BJRH3Uf9BYBt7VSzYmGjGoFzHLf+Sdcw8S4Pvxlb
	eS0mw=
X-Received: by 2002:a17:90b:1809:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3b5e06781b8mr9484661a91.35.1796641519554;
        Mon, 07 Dec 2026 03:05:19 -0800 (PST)
X-Received: by 2002:a17:90b:1809:b0:3b0:9deb:d991 with SMTP id 98e67ed59e1d1-3b5e06781b8mr9484636a91.35.1796641519137;
        Mon, 07 Dec 2026 03:05:19 -0800 (PST)
Received: from [10.218.0.115] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm22164432a91.6.2026.12.07.03.05.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:05:18 -0800 (PST)
Message-ID: <712d794c-3800-4904-8318-f36c5384ab79@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:35:13 +0530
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
 <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
Content-Language: en-US
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
In-Reply-To: <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX5ZgyP3ht2mNs
 2AuAILMicO/fxQ3Ts09CnmOejnQbho/hWCLhID7GxsnizfipS4oEUEiVtmfEUA7xaYqCn6jKIe8
 4piDgs7Gq0BOG1ICF2kmQM1rSDx0k20=
X-Proofpoint-GUID: vLcsfWVdd-TpPXQDScSziFnFsiOGRkP3
X-Proofpoint-ORIG-GUID: vLcsfWVdd-TpPXQDScSziFnFsiOGRkP3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX/5LsJ95PCc84
 fuONMzxBqgLKHNfKKkV3bH4iPzKC+ShOd2CBXZNG9Sp0YMf/uMDV286PmilOEmL/d6nufv6l3aA
 1eQHW+8jUKuihWiegR1HQqjFqvzD9FoC+ptlWqvWAygzGZpcaV/PCUvpzMgeYvG8vJJ/RunuXoO
 l4FDjpfwEu/K5RzcVRP0WZTUFEdTK8xlbI0Dm/ExKKJXArdVnR0dG6bDPySnCHmLDpkuxXCcCbH
 kU+qNouhNZylFyQMvTAVa2MIn6lX+ABEl4izF96ruv+ZX+ii7GRZHrAEf6SzkKRmG4SoF/t572q
 +4b6vuzQolQ7r/IZ1EOdF1jlaA+5WavW4tQVUwHNYSc/IetPl5EJTLmT9+UDOhT5hH32jS6a6Iv
 SZnVA1VwUscPPMyf4FRTjeAt3OzQpKZnrB7EMBNMgyDHsN3/nGq72fBDjjm0pEfQPXUZcjMgOC3
 MKOTVsED45ubemVfejw==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b1692f0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=PK66LPlzr0EqA1_EtBMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

On 12/7/2026 4:14 PM, Konrad Dybcio wrote:
> On 12/3/26 3:53 PM, Anurag Pateriya wrote:
>> ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
>> Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
>> describe the firmware streams of these remote processors as well, just
>> like the ADSP, CDSPs and SoCCP already covered by the overlay.
>>
>> Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
>> apps_smmu_0.
>>
>> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
>> ---
> 
> Why is patch 2 a fix to patch 1???
> 
> Konrad

Patch 2 isn't a fix to patch 1.
Patch 1 had already received Reviewed-By.
Since the adsp1 and adsp2 is enabled now,
I added those as a seperate patch instead modifying the earlier one.

Thanks,
Anurag
