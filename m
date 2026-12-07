Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640261;
	b=1qvfZgr8fN3oqBvgOh1YMSWAutXk1P4PbUDTcfLoVXIKnR3KZ4yGuCAEFuDFBUNgH38t
	 KRJDWWL5/dAu2Rb/0Cdsfk1wSbfWFGyDK4qpKizyD/DabsioXj54naxuSdIVC8zydN/L0
	 QV9M30P2RIvdUKx8LsqkDJ19FoDfs4Z38Gpd8AdI1TeAgRyrnHgz7TZ9G9eaf4HNfbffl
	 Ka2RFz6lbFWXGIsdxkVXFtm/Hj0S+tnsJwuxZ9hbRNCt1wK9uLrKqabhxPIuVec3MJCYQ
	 orWpXgkVCU2g45iO+PleLJweL737ZtYRFtDp40N7+rscfCFSlchtMG849gcqIBsRZWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=;
	b=c0ebeByn8OYpjNe6P1qvRg+NfAdHUkeRXfRIEuPgZAXxaGm33hr0ZrbEKUn1EzGZJzfz
	 XGYaxDw/5wXlDb8F9WeosD0Rcuh243V6vdnHJhnjD+5Il2tD5obKSponOPoyVOCnzWJUo
	 pkgDMnodN+mZiL7KWx26FGWjs3ge4oiwSqvphZwgl1wHrWGLcQYcpYxIIce+qBfhEd3t0
	 m8U/LgnrdOZRNAu3XIQl4PP1ELtqbbNnTTAJBtN2oXT90DzEZvQS2WJMzOjBRTsSLlGsE
	 E3VQo1dGyL5SS+/da5NRDxigS+lXp0j0Xte++VPm8IgZP0+o17TH+M+MxBBs7HLmRiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC0bJL9d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vf3nRH8c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4039D606A334
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 10:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4039D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC0bJL9d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vf3nRH8c
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7sW840458
	for <linux-remoteproc@vger.kernel.org>; Mon, 7 Dec 2026 10:44:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=; b=aC0bJL9d+EvL5mj9
	3wALnAWcKEPASMiRamSvpeagEgs9jsao2GWe53vPJKdwODxsxbo8WM6nv3X4AZ70
	WxaaM/18JXrfQQFcA1cGcYM+A0PlEAHP3KZ6Dg8tABDkIdol9vMGvcllYRBweUjP
	SHEMr5zdNJ9Pay5XfS1siP1ddtloyJ9dA2KVnRcmeIrYJjXmaZdiFvKKYmo3O8j+
	qkZXk/F1hclaEjecDLrfFDLqyyCVLcQYk/GdRvmb59b2neaEZoTk88VzB3UPZu/8
	/nZEZ3KIy8uh2O1EDAKwp8KTtSH/O2ImlCSwaaUgrH18+eGaHunefyICbqTT3TjI
	rOgYGA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9h39y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 10:44:20 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921db6a09fdso9107046d6.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 02:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640258; x=1797245058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=;
        b=Vf3nRH8cKMEhnfIb1wJX9xfiF3im9fHF8utTA65dRLqDm3IbruxQeAMQZvcnoo/RMs
         qfYF6wvCcqiioJzBcqUdU2WksFB9KmwJXZA1ZQ+O9seCmP5yrOK0MI9JHIjm86EPdwSS
         RvXqgoe3fQkXWNIvDTvtGcsNvDjnwgCbhVoikklEqpG1nFLdMuxyDWXpa29wGQS1iVEL
         /0flPbWKNr6hvMzwhjDv3EM+LH44y81oREAGeGdzQzGhO8Ip3eGZ8Gq6EEambbazIIy+
         AwOjz6yntR0Pe59daZ1okZzRXuZ+v3osSAoXjMdU+bUZzQFOwOlCmfi/vdcGkLNwgOEP
         9KlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640258; x=1797245058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=;
        b=KbJ653nBNrjZHYZqIQvIO8wyAouSKtoqhSHDyxbJYjoncoe0VezZ+TAgZNg+4GYsES
         j55vKtJuMQDgrMLhQuL5EpT0k5GNf3yIp+CxFbZvRU2ekcY4kPolo0Q/qn7mqH2sdCnu
         qFghmPWQ4B2QBtQkPO1LNRTdoBHRLwtraBDNdtPVNcI2ms2nprnbhun8665tOMKUZTHt
         Tas8LgST9swq3nqN8HXLD2SWVPsN0SQqQ6pW0+83u8v66NUUD/RnZ/jXBe81TnZBxb5r
         tEVPbaZB6LyXh5EmUiI4KBf7r64NR5sD43PsIk8OHq+4rsnQhiR+3qxJl/V+OsHR0A95
         OJ0Q==
X-Forwarded-Encrypted: i=1; AL+hErEJbZjQp5lVwlgZXIbaT3Q7+KiOwozxVBM0yVQD5nJ00nUhX0ALhe0YRgkfDJdW0XCFIt7aSjQLcKHP3d0yvIpp@vger.kernel.org
X-Gm-Message-State: AB4q+uEEuYbuLwl4wnTmDTYbgTQQMWsH4dbHCqbf96h/EpYQ8FhkJpBW
	1ZJBWDoY6orrWLypI0VcHaJ4qzVvYC5OtMOSK+DnC1wtm9802UpDfW0QYFy5lDEAIhak7D+x2iG
	IFrIPjajLI5aX8hH0M4yw4/V8AA4FH0YSCW5dfaJFgvrM6jhbGL2ERvCfBz29FcNY/8fFP6aY
X-Gm-Gg: AZFdTZerCM9NOcblxByOizhjutHN+nxx1uO+5q01xAtvr2mF5CA6iA5bKPXKCjhg2sv
	iG2JzysOd3wFqzx+nT35JT9X8eUsON5zAWhAQTC3ztXLtSQXGLRJK/OzfeTH2vU66D2iluKShf4
	xZ/Al+Lhy2WKrWJJ/5O/wxLzkUty4ZS4IYYIOULYr1VNC2JB4mYCUt7RLCEJ2WY3Omq05zFI9Ff
	kNeap8Imj+6jAeUkR8PLXlgBT8Lpw7Ft77CQ2auRm7IgOg7wu2nynVPBQiS4RPqh+0931p68yHZ
	8+rzkK0GddnnAQxIbKTTYhAnjFK/x+wZ/1zGKOPJJNQmRMWrNxa1FnX62Y+Hzr6/9iQxT6EhGEi
	pvtd+nddhOwBGyieTAkgHHN8Jeb/ASF1ENlo912Eq2V0tnVe6NA5Jcec+YmQ8OADnmdPyLg==
X-Received: by 2002:a05:6214:5847:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-921f3fe2586mr98473646d6.5.1796640258323;
        Mon, 07 Dec 2026 02:44:18 -0800 (PST)
X-Received: by 2002:a05:6214:5847:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-921f3fe2586mr98473436d6.5.1796640257909;
        Mon, 07 Dec 2026 02:44:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm413146466b.5.2026.12.07.02.44.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:44:17 -0800 (PST)
Message-ID: <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:44:13 +0100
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
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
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
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX0/zwQBk7JYk/
 x8Er5CEzoI4jEfIOzr78EBr1dUhTUvghSC/b6s3UVGBb1jyftcncK0eYltF+UPsrSbSfC/tNee9
 BTb2wVNEpWS+F4LjvrkGI7rKfwUlbwBjMReEC77kFtGziLUY0EKvJqykpbcxV4SOOwq6AvnDVsR
 J8v6tvHE5nKoAHmw0rimFD5to2OxZnInv8rX7TAXrjysTj9W2InEFBzNjPPxxfH7iAqw7+kHIxa
 ceKcgfcSmKhL0MUU0ePRbOhyu8SFfDpc6FupNUfi5+MskTV1mZSLOnYN4/CEMzEx1/EY4L99kLA
 ujEgqOJ+CNcVL8zg5eD/qEz2KUgoSm5jSG/06wNNXOmrsHgG0yAWOOfmgM7eViL6pvNp6WX2B9k
 c7YNrbJ59HEUeyYc/dLpQJAyAhIcVK0ZX4tU0Mlryk/sm4+InTsaquKMyvbM5z860tH+j8RQ5yy
 4eAP30Ke4CC4b5OWsSA==
X-Proofpoint-ORIG-GUID: LiW_lg0yS03lBZ8aW354BV4xfUX5WPp0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX5OHwODLcr/4/
 URjSvhuAdLIgKVXY6T8mEtyDeIlDOKIU1Nbhv5UGpc1O2oRBT/WuVjB2FPfsQfTKX6CeajyYk1+
 W/cFwT/NXyCKDxZDq/DlFh6xcwZGxhw=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b168e04 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=3sJBi7i2N7GZoAgoC_EA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: LiW_lg0yS03lBZ8aW354BV4xfUX5WPp0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/3/26 3:53 PM, Anurag Pateriya wrote:
> ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
> Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
> describe the firmware streams of these remote processors as well, just
> like the ADSP, CDSPs and SoCCP already covered by the overlay.
> 
> Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
> apps_smmu_0.
> 
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---

Why is patch 2 a fix to patch 1???

Konrad
