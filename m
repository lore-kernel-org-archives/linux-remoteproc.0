Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029375;
	b=RtCVOm4QfUQR6lW4iqoq0G0wo8/6WYu+Tlh8oxtDLZC/IyocY+QtPwYOWSppwTKdTmLC
	 m9eg2ZAfBwi1u4PaPaOgqtzoeNG+F95sk2xe/+4FVFJRIHX3ZJ3K5p+qDVoLgnwGxnkQu
	 kjhMR+Od9NOQwDHmKZCs3vnxTBWECXtDxCslx6BN7lOWyq9T0Y2GyQwE0s18EFQL92djy
	 PXeHh2wbTIFRMdrZl1uYxV+qG670gXVFLNA16uVtaZ8SqbKwsQWaJNo49B0FDI9B+zwJU
	 V3QoLidm3ZZaJ06DPsF0RoiS9HjYGDInE0RnJ5h3xTdPYoKcSZnmKAI4lSXg5U7kmSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029375;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b+E7taCIQky2d6C9VSmuRA7BrnEkbcX7oKAtJBzXoO4=;
	b=mAXSM0dTPQdlipy6KDd7+OtAYiI6+lwNNwXKGmAAUWz890V0vbQRPbYD9xdpLU3e9UVW
	 wGypX0l1oXD50IK/p9aLOk6+JF6cEIztQM0J1wKC/ljSbinOWEgOvItejJYdObQCIJnht
	 2gH65ONafkjLxXGd28OM4aoZYDhxYOKw6lq3dCD9HySof+7j5mXS3hgtWcaXsly7RCHy5
	 nbjNjM1A/dCxWVLvTAcGifaCOHVZVlRldVZQ726WQHTZoJtO/E5pfeNgKJTj51ER7WDkC
	 8O1nRT6WiVzAiE+3r45lB0YLxlwfuzWAt6bOnRjIqnX0sO6m8XTYOAxeXSNLCkzDt4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n8JPbxuu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VindeAsF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFC5606A31C
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 09:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BFC5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n8JPbxuu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VindeAsF
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GJ9Z1808435
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 09:02:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b+E7taCIQky2d6C9VSmuRA7BrnEkbcX7oKAtJBzXoO4=; b=n8JPbxuuc61CEFLp
	YlT90LvLQXH3PBpUt5kdrW0D4nRgVhLjzSigGmzifi4doud11g01jWXu6LwVvO7e
	5yWqcv7DSssondPYNnzXhx2pwLodSMgKPK83tgIwEwysl1Ktmd28SBN820JyaQT4
	EqB/Wz/ZJlSM1A7r1mlmwPJfqVL22ne8LTMlu4GRKEMB+9eiwQsDkSS3VOXB/dA8
	pAP8qF4W2ZgbFWhnt83UkbReRiD+VChFXrcef0/naxoPp8kv2p+3of5uFgEukmAE
	D+nnLMnLtKsIszRELx5c8wKkOWOsyLDGokWFZP7MnWA4zoTPxBAQNo/p01G3sRG8
	2fzp1Q==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u5jkm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 09:02:54 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71acb14d90aso271098eaf.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 01:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029374; x=1796634174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+E7taCIQky2d6C9VSmuRA7BrnEkbcX7oKAtJBzXoO4=;
        b=VindeAsFbKtkoSV/d1RPt7+s4wEVZO31jy9co9k8Xue4lVkL5YOMlr6akupC+Vhf6W
         7vCZc4dVwJMqjYGXJagtMQ6yuHJsgmdHFsHeh0jn06wR6/UCEmHVmeTurh3JEc5tpw79
         pj6sJOCPEKh1F4guLcLko0UmF0Aj3WIO7ha9hcXnQsEhv6gPqwzf2Tf8BGEmuKK6OFjo
         Hwoydf/y8JW8QXURPVmHAR5g4EHhY9AYcGiL35jDStlyf3DN3gj16MWwUQ2D3SRMqkFA
         MF6AlqyGcszvSJFwRyX6eELQ4rCB+/2m4gaIk53uNXxIXTUlGnnTP1I/ZtAs2Yg5VzpV
         1ZSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029374; x=1796634174;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+E7taCIQky2d6C9VSmuRA7BrnEkbcX7oKAtJBzXoO4=;
        b=PgVGT5tPCMwr+4YViQ6VZLVz5wcdOklpKlmWxRQk00wcw1EnbzUH4GsjxVkz94ysKz
         fyg4JwiEnMbaoJDW9ezcczXIDjBVL52NwNqrZuqpxKuWu/Vo5IYXh+Zmpr+7tPTUQoe1
         WxTcZ8yPNg3Dz9EcdwYQk9tlqir7J1x6o5l2g0EU+vLiOH6rzwq6rZwl9l4y/larzeC4
         w8shANfMQ5uC57539WBpaCcvN2JkSyeDnP3jsJQbSmfdzcyygKHX+HQdSbiUpekEi78O
         tCILXBdocWgBAL+XKVZUS8BA3djEaZfXTYlXnFwJYLZhTKy3mixJw81QYH2IDQ3INaNr
         EzrA==
X-Forwarded-Encrypted: i=1; AL+hErFHwnGpb6cwtiySTW7HvaxgDZiaTT54kR0aIH7MPt+R35gJFWsAU+DGUiDjsm1/npuitZWfr2ZYSQTrU28E4YS5@vger.kernel.org
X-Gm-Message-State: APuU4Z/MslsgVqtUM9j8Y6y+s+Bl6DCOL6lKKjyuJhTsf5PEiyIFsYDV
	dg0XHBFTKx+iNKGLIqmKXkO8lbxEHB/L6tvlA2Tv1WKDlYYB4l9k1ra5MFZ1yx5uw2fxq025YJo
	WnIrf/m4Jbpnph98lfIRtF9wm78hCelMI/Ue5GRQlzg2Nizg22eqtZEdJ6VZXYhabb5/I18TD
X-Gm-Gg: AZFdTZe7TRBJ4gwWh4LqjJBoHVDh66ehI2+SWuB1MH7Y1qXBiq04iTEjKP3gfpkgWT6
	cgSk+zhLvHd32Lq7xc9aFBoVbezN6P1ZyGq9JsOJPBOd+ough5tbqJF238xDcgVQVWDHVX0M1Y1
	oPFY4igbfHJxhtWwUhbkdr/OVBc7VzrHfT/IvWkxOIX8cStNWoLO5R7MbXHQwPdyZqMoiY+Z4mY
	JpJLDV3oxMYW393E7644n5mUA9CU1t6mwQER35EZVaTmJ3mx2Dsc71QXf8B8SK7iGziAYPIuMv2
	SPo1HOoE9tf9Ff5tsA76NomobA7es96LbzrDfLJSsKfoYpDe58iD3Mcj7V9B9Vf356g0tK2uIX9
	QAar1hZUQyDWoXALz9cNleFXC3QUqfUbmJ7Yurz6YsLPOuNpK/Z/TvRPFvhDgX6cD0pA6c44=
X-Received: by 2002:a9d:7448:0:b0:863:6bf7:c262 with SMTP id 46e09a7af769-8636bf7c46fmr19864292a34.3.1796029373676;
        Mon, 30 Nov 2026 01:02:53 -0800 (PST)
X-Received: by 2002:a9d:7448:0:b0:863:6bf7:c262 with SMTP id 46e09a7af769-8636bf7c46fmr19864256a34.3.1796029373280;
        Mon, 30 Nov 2026 01:02:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1125639866b.58.2026.11.30.01.02.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:02:52 -0800 (PST)
Message-ID: <58e5d667-d00b-4e45-bb69-6a275d0c6655@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:02:50 +0100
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
Subject: Re: [PATCH v2] remoteproc: qcom_q6v5_pas: Don't mask shutdown error
 with SMEM lock bust
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org, abelvesa@kernel.org
Cc: quic_clew@quicinc.com, quic_rmaina@quicinc.com, konradybcio@kernel.org,
        rajendra.nayak@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261130060331.534850-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130060331.534850-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfXzVlPwbU0eDhX
 LNgosItaDjLJk47bKzPV+CYV2S4Qou5sPxnnVDJOLyrA9cyK/XkJCtyVAxk3DRaKFSny4RDwxCR
 lOJRu57W1padr7U60pQ5uhqxdJJPM/VFVL13v1D1eJ3zCrZrEpaGX4axcB+1j1u7Vt5Y9OLL1b2
 zf+TLQWq5gb/FoMkxFZvBrtQt310A4ThUbyZCPfijmkjaoCQcljEgKbQEUZxmN6MVDRGpS+1ucA
 VicA60+7G4BjORbNAxyWm7b/FhAVYa2Xi8+xRFjbQLMmIBWy47FAOuqLQEGyMnBBvyXexAdyaKk
 9DbO3qugRwVIbrlaUmgJB2uTHR4e+wUCqIb07R/b8mu1dmXRZwE4ilo59orTlCNmAvNac06n/VC
 4uH8BRo3Xzvemr08YAIkmQG6fOP27lUmy5QaP2GYjzh+c4nyEmohVcNlbKrBMypQGKe0vfYjknP
 /wd1Zhe+0p+jkPGDC8w==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0d3bbe cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=WtOPqXXSxKXoanhK2a8A:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX+nJmXYbJ+Xpb
 LCH1fVTvo6GWzLA2xy/TYRWUJPOSDEM/x969xjzZu68SOZ2CNzJ6MlgNu7dFY+fU/T7IiDTKHS+
 t6wJHDNKVLmHXGYSezeLZfFpoRVw8pM=
X-Proofpoint-GUID: n1j8Sh2S6IICgy_v0JqJcLs5eD9QhzfM
X-Proofpoint-ORIG-GUID: n1j8Sh2S6IICgy_v0JqJcLs5eD9QhzfM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/30/26 7:03 AM, Gopikrishna Garmidi wrote:
> In qcom_pas_stop(), the return value of
> qcom_smem_bust_hwspin_lock_by_host() is assigned to ret, which discards
> the result of qcom_pas_shutdown() (and of the DTB shutdown) collected
> above. A failed shutdown is then reported as success whenever the lock
> bust works, and the caller carries on as if the remote processor were
> safely stopped.
> 
> Commit 9db31edf92dd ("remoteproc: qcom_q6v5_pas: Fix error masking in
> qcom_pas_stop()") fixed the same problem for the DTB shutdown but missed
> this one. Keep the first error and only report the lock bust result if
> nothing failed before it.
> 
> Fixes: 568b13b65078 ("remoteproc: qcom_q6v5_pas: Add hwspinlock bust on stop")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
> Changes in v2:
> - Drop the Assisted-by tag, it was removed from the documentation (Konrad)
> - Link to v1: https://lore.kernel.org/all/20261127092656.2064915-1-gopikrishna.garmidi@oss.qualcomm.com/
> 
>  drivers/remoteproc/qcom_q6v5_pas.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
> index 232bf9b349cf..80740c1bdb1e 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
> @@ -464,8 +464,13 @@ static int qcom_pas_stop(struct rproc *rproc)
>  	if (handover)
>  		qcom_pas_handover(&pas->q6v5);
>  
> -	if (pas->smem_host_id)
> -		ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
> +	if (pas->smem_host_id) {
> +		int bust_ret;
> +
> +		bust_ret = qcom_smem_bust_hwspin_lock_by_host(pas->smem_host_id);
> +		if (!ret)
> +			ret = bust_ret;

nit: we could return directly from here

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
