Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032955;
	b=X/M7uTUuo0ro55KtseMbnLmxpKuDvorIrsU8o1K/T6w4sMB7oBfp1mE4cZSlc/GjAyDU
	 RfuMt6PYN0pLIV4N2mrdzd3sdfzwKOIzdUI8g3RNO5WxRQjIYZCv7tnDrS4X406m4+RCt
	 2Oph9+2OTuSEfLBjID3pt5o/q2WQPTxkxK/vS9/fmK0aihV+Jicd5Y3ZstdaCDCThzWOb
	 yIKoeTqyCpdVm60gjz2ZiATe0RBFEyIfVYtO0uWGeTAlnH+4nV4tSuoYGHNQe6xQ2KWAI
	 ReoBwPfscyCkuXius+aJBxRQjpq9E597wBNbCq2Qhbd96KSJMPAVJzvrzVNuwVKdiNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JXHRwaWnB1LRlVnptIeR6k+LHSzg0luLqoC2D00NHuc=;
	b=F8AbpGyPxKpSB6X17IEpiDsZQf0CnKQnk7jeqXvR0ArjcSgcpcnfl/6VwdCm2adx+jil
	 urfYpHwCwdWzaFtdHLMZRgWziB3IKqApBZF+ttdz5XL9PRgWFRmIydmIRk3OIVGHuYK1L
	 XRkbWL+ljYg7qSad2PXCJZoKwMwRPM5z4fINlD0qKIp9opJnmi83wkjwWA8ppJAb+wSoB
	 0Da3TLcIuovulDVfkkQHqLhwQc0exOc4Lyj7MwGj8L6UBO8WhqpgFama1bM4We8hfYlDr
	 iqQbvRrtilZfJ0yxbnniGZTMnuLZtHU1JgkiGe8/Hr8dV3JjmaX4AgJtBSqLGLZVk4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M1VydG79;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1B4taS6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE6B606A320
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 10:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE6B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M1VydG79;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1B4taS6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2JG3220039
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 10:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JXHRwaWnB1LRlVnptIeR6k+LHSzg0luLqoC2D00NHuc=; b=M1VydG79W4vSRKLr
	hObnsYu0fd0ChV4x3tTJV2Fw8bDz57dwFLQVbfxqLEN2ov/9RkGKD2hp0Ih4YS85
	o9PxGC2WOdatT0kLbuULI1Li9t27aZXH64/G6rBdEh3ChKXi99NI/C+1iGutNkqO
	22nxnOtt8BPLUkWPGghjlE4ZrdGRBjbVWEh6T2lvw/LEW3ffIoC6AYzwVvK3+rOS
	wmdxYJ0ivLohkci4azMocFNb4uoc0OaTY0PpGDuz6T7epLehvIDOMFPGOoqaMEXP
	YCx/Vf8JbK4QycM1WszSckkqr0lURCTYm2skaM4+GnbbzUNu4B8CdIGon5zEsdB0
	owgRBQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnep3nd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 10:02:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23377811cf.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 02:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032953; x=1796637753; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JXHRwaWnB1LRlVnptIeR6k+LHSzg0luLqoC2D00NHuc=;
        b=B1B4taS6RrsVhr3ATbudVpWDxotbTGsJCoM+y2ykd6AG+SiSILTchqT0CtmLd6EAP4
         iQ4St3g87/C+hLr+ueqwQJcc4+u4UlzFdTWYrAIiORTTBSFP7cwrqtCGtFTYKPIFgLTD
         eHnrT4TRAyVh0KCnESIPs5fPcI0BJDA2jeCtpaK1aTBSZAUdp8wa+izj1gUPsTKrbP7Z
         9yN8LzBpTrVBi3gvq0i6wHZJzo6o8BQ6IFn5svao5p3m6jrYe6zTK1QskZC1BGGCm0Zu
         cUwBXKRDWMknK/mwXsvsWFwcw1cEEEtGAy1EjSfWdEC4Jnoma/SNpiShuuFSOlJlP2C7
         9OtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032953; x=1796637753;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXHRwaWnB1LRlVnptIeR6k+LHSzg0luLqoC2D00NHuc=;
        b=XmnzBjVafGcZrRZzItCzN243qiOQ/L4nmTAfhkmYeIX2ZgvxkyTxjPvtTNNLxrLiKi
         Qu859gEc2gA2UOyfmaaZxVUJxf78gb/DNe1Z+HLpRIZjYeyuHBQRNVoy0o9u4LnwGm3W
         ecvlc2eE31qlDGTZ3WSjdvZkbpMSZo3uGcT7c5yLByjCb8pZkf0TxBGYsk1h8qtnPgCy
         HelVT8FuZeTuZFbDYLlp+dYwL+tas0qgV3n4jJpTjtsgupWFThmq7Wgi81n9iwSKO7Ho
         FHHABC3+pQMM2A8csfOhWCkw2LlYfmWz7PRztehBbAEc/8VYAgIv6tNtqwPdpVZwII4x
         7agQ==
X-Forwarded-Encrypted: i=1; AL+hErEGwOiqt0Un0Jjf1hDgquuILeNiuz93m7MO/KmsFO1xk46TPUq/SW2tq68ILUZ+cUIeNIvDV1eSjeHoJI6mnX4w@vger.kernel.org
X-Gm-Message-State: APuU4Z88PXPAYTBTOMAn5kR9gNudmRa1yLG5MTyPU4OWr9XvMSbp+Ybh
	xztK6niLKVoRJxkp+OkodivHusw2NKktn8ss0bg0jJkjTkUQXSVrXW8OwKcczFPYmg4Zg9rceGV
	f8fzUYZ+HUQPKdgukjz8YQ4sjUuu5BE79HOqknE48bK/kHX7Nyhhe3q7Z1epsgXtBvvNpVS+3
X-Gm-Gg: AZFdTZeG6xeSD/LbQVM1LDBvtG5EfXgxBS9nZCSTTboXPfKM9HtIwJLNC6FJ/4FmMc+
	lJw3+JCq3PCzWGHq002VQdm3mCmLuNqowRKbYHo6fvr/JenFD9zvcWb+TY6AmG6bqK5A9qWLYRC
	Ad8g24/EPqJaUFnPCzVQ/mJ1aSmjzh81XZ9ZzMdHf2mCLL1GvA89+mjxBVA6GNYeOo3SWhB2E5l
	3d8BcKGlsiS/UIPrV2SVIi6u9B5HZKKTJAflNvCuY+BWqwHOMCb59o8jU+xwFq3e6xvQeYF10xQ
	82EBubSLRr/bzeRPomQF970XXlVFxbZ6VvVDjQm56yMlu/TJTBy3za/Yk6WjDF3ccfXJjc5MXHR
	CTCe9AuqIrnJegdux27onCPGtCJICodheBD9GTcS2OwTUFKD9on5lpRDXrgWvSXWJIGNuRik=
X-Received: by 2002:a05:620a:a007:b0:949:7a4f:1604 with SMTP id af79cd13be357-949bab4cf05mr5822467085a.5.1796032953455;
        Mon, 30 Nov 2026 02:02:33 -0800 (PST)
X-Received: by 2002:a05:620a:a007:b0:949:7a4f:1604 with SMTP id af79cd13be357-949bab4cf05mr5822462485a.5.1796032952884;
        Mon, 30 Nov 2026 02:02:32 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e77d8sm13712316a12.14.2026.11.30.02.02.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:02:31 -0800 (PST)
Message-ID: <559f6ec7-ec8c-4856-97a6-d52922321a86@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:02:29 +0100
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
Subject: Re: [PATCH] remoteproc: qcom: ssr: Check kstrdup_const() result in
 qcom_ssr_get_subsys()
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org,
        dmitry.baryshkov@oss.qualcomm.com
Cc: elder@kernel.org, sidgup@codeaurora.org, rishabhb@codeaurora.org,
        sibi.sankar@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261130095354.671481-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130095354.671481-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: H5h-cYdtKAitlpHHTD7scpvfoYWFcSjO
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d49ba cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pMAlaWWXQHOqz7T7TJkA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX6sy9i4AHTbd+
 7e7+iLhKMeuJGKv6cZ07AkUhGkjgduYoWaxabCYirkzTB3G0svZ3FWbh6E2OpSj2ptJnk1aakqu
 4+vuBVenPI08mOXfas5HikLEgoT3NLYPH/Fjdn1s9IlcSZMRwVKw2Lv7yrfmy7mkjfj/wfmR0M4
 KcuB1FTuO2bGWKsyZQ6gA7BPcwnciyo1waoiwQ3sm8XxaQVG3fNcW0S8BM6+WxtIfHqHo+cIZ7T
 ZeEuHL4B+gIrKZI7+tGrBwcHXlInMnuyFme4BkcWKsV6WUMcV1l8aYt1K348C7T7ZvpYB0pZoWF
 WNadFfkCGpnrIQlSa1yJp7ilqFAJdjuG+4EShP2aT6zFGWHCxY/K1vyZxwMjEMzUUbbc0qdkMeD
 E3fdJkhyriYqrW4FfichdtuhbptySuQTVbq25eifLMKzOPH8K1aN9pKnvm71JrRnEtuhI+mALpv
 LS/IImpdgmHjZviCopg==
X-Proofpoint-GUID: H5h-cYdtKAitlpHHTD7scpvfoYWFcSjO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX3MxZie5vxAaG
 SyBpcsGAgD9PFTPJiCKcgtS7o+GAfPnckP7K+Fx1gu/t2u8/3Lto1qDh79BWzFe+2GxQ7H+0ywI
 D/9HukakjPaIToNMjfR+96XQ4a5Y+Ns=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/30/26 10:53 AM, Gopikrishna Garmidi wrote:
> qcom_ssr_get_subsys() stores the result of kstrdup_const() in info->name
> without checking it. On allocation failure the new subsystem is still
> added to the global list with a NULL name, and the next lookup does
> strcmp(info->name, name) on it and crashes.
> 
> Free the entry and return -ENOMEM when the name can't be duplicated.
> 
> Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
>  drivers/remoteproc/qcom_common.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
> index 5294e327f158..2bea0c3a61a7 100644
> --- a/drivers/remoteproc/qcom_common.c
> +++ b/drivers/remoteproc/qcom_common.c
> @@ -395,6 +395,11 @@ static struct qcom_ssr_subsystem *qcom_ssr_get_subsys(const char *name)
>  		goto out;
>  	}
>  	info->name = kstrdup_const(name, GFP_KERNEL);
> +	if (!info->name) {
> +		kfree(info);
> +		info = ERR_PTR(-ENOMEM);
> +		goto out;
> +	}
>  	srcu_init_notifier_head(&info->notifier_list);

If you switch this function to use guard(mutex), we can do direct
returns here and above

anyway

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
