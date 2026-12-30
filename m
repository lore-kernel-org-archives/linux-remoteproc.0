Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601270;
	b=Q6CUlrMqmwczEFyBufJtieb4csdyphh9fWE+xtWoVi8gqCoo6/CUVKpHG2HKmZMsckPq
	 wYlAx0gs/ZwSGT9JOmL7VKPN+gnSspM9QuOQpBG5LnX1bBDP1iRO0wyvL/+zFumrzXsmy
	 iGGEtAJvBZ1woIZEFAGnjsRqLpJuCaCtgRiwspNNOg2YtRVDQWVqyJxydLshC1vnnPyCH
	 wkWU68pr4WGq2tI/Oq+ND7lGc+7Wj7fL51cxU46vqPqT4SCCaHhlgwZBmBy0RUYJoZp9O
	 k7m/FR9KrxbIBgeyTyjUsJkNSh8X26AT3g/AqWY6XLr7FNacaGJtBruzw24QTGPLm1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
	b=pST6f3uqV3neauJCBZZoZNL+Jt/8B5oMZZoabnl7tXnxzPfrK+PX0WK5+je/Z5MEfbTx
	 Q1uAEGWLmS4DoKGJdjp3Z4vi8duxV4zQboqoKTbmTmJYIGkbgnU6VZCjxV7EiqVCu7Oh4
	 k95LqkGSQALrverd7LYZaxICs2XgQ3/hci8iBBgsE/npNu3cplgkW2JffmHSZ9seYmb0V
	 6IcQJfSYKXrPr+BNICBk5PytRM3j0Vvw/gnw6VbyKilbhKehVe0S+FOSae8HM3TxqNHXj
	 +UCWBD230eaaYRQA1KOBWCcJDkhnPfFY5xOU5NW5WopzWZYYhIypJpoaacqwRTxJo5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eyF1ze6t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZnJe2bb8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED7F606A335
	for <linux-remoteproc@vger.kernel.org>; Wed, 30 Dec 2026 03:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED7F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eyF1ze6t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZnJe2bb8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbTdv3092522
	for <linux-remoteproc@vger.kernel.org>; Wed, 30 Dec 2026 03:27:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=; b=eyF1ze6t3AznGipx
	3YPOR+y8aLjgkOAdEbwc9adAxKlPQnPxNjZvJPv5MgjfzQyVZGEcg941D6ENdGln
	n+xwG5UNXG9i6eEwjF3WgM6Qb8bdJsdXzil/enwhhAVhDvkJHX8Ucrs+zotha9JJ
	en0T2DxPg1GnD4bJqHiY6SL7eWnDXestcK4ZFD1U4VVGR94brk8FfXThvBsITwoN
	ncsXV0BCsuDJhz1MHXfRtxQNZCQWl9jW/gbZMTSo9FIh2vLUdJCtAODhRPAkmbKh
	xHY2EaReLt1nO2Hyn3VWyC77x6L8bGRr4UFAqEahSoWalOfDf6R6D0WtOafFY+th
	JB2jOQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawgtnh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 30 Dec 2026 03:27:48 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce46c12f1b5so3818036a12.1
        for <linux-remoteproc@vger.kernel.org>; Tue, 29 Dec 2026 19:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798601267; x=1799206067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
        b=ZnJe2bb8X8JElbhO+NSFf9ykHJv9d4LQFU/aPciJSt7BCy2HkuN6VLWbEOHvXrOXvw
         TSYldMoMJvhFi3NXxgjlkB2SnyhkPw7IFjetxz8WBQJ+tgbO67bIAusH2eY1cEVi86DT
         CTWLEjsATM1X9ZpwGcGQJ2C6L0egj17Ofhf/kBV02RWvjK7wdZkBuMS9gXTf2plDiONg
         O+EhrlHFkvFja28COFvycWflXDjqXzx7DekagZiQ/Z+KsX2Tv956Uy+glR/xx/gtUPqO
         flZvvYs9OBBm8jDfIsZdwSAVwGyLO+COIfSn1hAI028W/9IRNjrIgzI0IEOdPB735ost
         GSiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601267; x=1799206067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
        b=lDQZfXGIaNrHK2YZtKXzSRpnpTbprZgPSHlsY8fSLBokvY4QYfN3twBwXyrfWOV18n
         CmwidD5REIroHT0y9SnoioKDO5LGiJOoCI+DJnP+5JhRkQsn7qRVVxdbartj2EqUT9Ud
         jxFiWxyTHjpI7eNTTww3I6g+v2D/gmulkQltTCPfEIpHL4+jokaSHf7nUP8irdvEQ6vJ
         Jy5qxf4n5FrSc5Cdr6vkD2zW3EGvAP/bZf9U96snoq4WzKcqx1Twn4XAlH2rqRWcvQig
         hjUHD15vpAOvi4WeMeZHXgmoYn4UVUJxcIxbF6AQCtCTBP55wdY1K+UQi8iXxuRYk0RM
         A2Ig==
X-Forwarded-Encrypted: i=1; AL+hErEEYr/r0cq/LOsBb1kGos0ZF/ug3McQLJBu2pXfhRtlLQN5rswBR5HZNMRWDYriqsA0q1lbXaeUNTbgPvbQujHm@vger.kernel.org
X-Gm-Message-State: AB4q+uFzx9G9f9IJUmDEhhvqil9JIfffA/0GBYy8CtCfnsCK6CK4npJB
	L/GArw40t5PAd3APM6aEocyyCz1TGToOxFVEbdeF0pe+T4aJyYR3NWWXhPP7WDXPemBGpdg0kn4
	x1O8/mNn3g9JX7UbTav4DLL6H+LgghXPLeCxAuIjxQKy5XKtA0NAB8HsmSH0JTdaDylUFnM6N
X-Gm-Gg: AZFdTZcwrTiwC94NUW8j/SOGTglUlAHEuO+jKdSq6IeTMcdYA5nT0Ts9aMmXMLCxnB9
	tGT//tTydcLBvfZKvHvFzUWzoIL/rNOpRO6rjPNZyjpdLTN0XQZJSnW91JthXrwyrE4615eePmE
	FhP24ot+1efDBFtu141tA4qNSoZN/x6k36gBB6HPCdL+3B96m9D2204SX9RnqoKBw5tyngBRWwu
	WBTDDUpUSBYaW5cTB9yA/RhDeoJ+PDjVTk3aGOM5pHbO16UwvXDcPTJ7tyH2phJtZyxvZnmrALu
	8e+hslktXTIIRn9aiWo/3eMDz0fcmcaoVaP1uZhLPUsY23d4mOIJ4CHgzqTuwjxHJ07x/Fze8Yk
	6wNR5b9p/R4xCNCY89BJAlJxv+n5TY1Jr1RlMs5AQW6CS6Z1d4H7ZDmad3E8XJ4cz6dwz2WRnwL
	Y9ERIz85IOUheAfWdjkUxVtALjVIWI3Ka2aRKCHUo=
X-Received: by 2002:a05:6a21:6116:b0:424:7416:6dfd with SMTP id adf61e73a8af0-430de2f0266mr24042010637.62.1798601267470;
        Tue, 29 Dec 2026 19:27:47 -0800 (PST)
X-Received: by 2002:a05:6a21:6116:b0:424:7416:6dfd with SMTP id adf61e73a8af0-430de2f0266mr24041988637.62.1798601267064;
        Tue, 29 Dec 2026 19:27:47 -0800 (PST)
Received: from [10.133.33.41] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12aed8sm17046669a12.27.2026.12.29.19.27.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 19:27:46 -0800 (PST)
Message-ID: <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:27:40 +0800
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
Subject: Re: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
To: Chia-I Wu <olvaffe@gmail.com>, Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-remoteproc@vger.kernel.org
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ovYf7yn1WtKLX-9es8U8HhD6Uj_nWGlm
X-Proofpoint-ORIG-GUID: ovYf7yn1WtKLX-9es8U8HhD6Uj_nWGlm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfX7uTuEfO40C2D
 yDruwPalApZPd0WqGUWFOqpjHqsXWZEjO/f6XEGi72KtxDsQ/8N8sX/GNDXkDgxkutqMg9tlRN4
 JwLzNuhAyQ711FOSJT3xTMEzPl3STGo=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b347a34 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=RW_WBB6k_gAAaxkNOjcA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfX+qE+RK18/ujX
 1+YeyTIxUXx4BKj4aHWuTfFhjAM6NVLPxr4ElJCUmiwrNhqL1Et9b+AQQ0TPE2pfcELXB7XBT6m
 Kcq4JJN7Ng5jtveCbWiuTY4R/gRf7wZ97Jr8NzmQE9LpllKXKxJViunDaPj9jSJO2Cx87vP1pT5
 jW9e7+gCpg/QsayiKek7zpDBZOEpvPU2XKof0cDC043PIv4fayi1R6lKiy7E1CQxsdJfHhDjoVt
 7h4+yXvXG/PgHa5h1lBLtPAE6Duz44AJcgUqrg80e/K4SR7DVN2kvLOT15Akn2+wdZxITmQcjU9
 JJ+wCWvJtQoaz0nqpRR9QgU1uxc/r8vcRHfLUHeDHFFHRM9D2m2O1tNxCXUDtPO65F0TJc476n4
 niTtMWoNDHg2t3r20Ic2OqM9EG8pajRqZ9NxJbGR2X/RfNBcCpYMOAKNMUXLLvNjboatTY7IE0G
 Jh9CKHUlyjFKQpFTXgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300013



On 12/29/2026 9:31 AM, Chia-I Wu wrote:
> When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no

The code doesn't check EL2; the condition is "DSP has iommus and
firmware lacks GET_RSCTABLE".

> choice but to fall back to IOMMU_DOMAIN_IDENTITY.
> 
> Assisted-by: LLM
> Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> ---
>   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
>   1 file changed, 13 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> index 583bd58fc7b5c..3a743ce3d89ce 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> @@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
>   	{ }
>   };
>   
> +static const struct of_device_id qcom_smmu_pas_client_of_match[] __maybe_unused = {
> +	{ .compatible = "qcom,x1e80100-adsp-pas" },
> +	{ .compatible = "qcom,x1e80100-cdsp-pas" },
> +	{ }
> +};
> +
>   static const char * const qcom_smmu_500_tlbival_errata[] = {
>   	"qcom,eliza-smmu-500",
>   	"qcom,glymur-smmu-500",
> @@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_device *smmu, int idx)
>   
>   static int qcom_smmu_def_domain_type(struct device *dev)
>   {
> -	const struct of_device_id *match =
> -		of_match_device(qcom_smmu_client_of_match, dev);
> +	if (of_match_device(qcom_smmu_client_of_match, dev))
> +		return IOMMU_DOMAIN_IDENTITY;
> +
> +	if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
> +	    !qcom_scm_is_pas_get_rsc_table_available())

Why SCM directly rather than qcom_pas_is_get_rsc_table_available()
from patch 1? If it's probe ordering, please add a comment.

> +		return IOMMU_DOMAIN_IDENTITY;
>   
> -	return match ? IOMMU_DOMAIN_IDENTITY : 0;
> +	return 0;
>   }
>   
>   static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
> 

-- 
Best Regards,
Yijie

