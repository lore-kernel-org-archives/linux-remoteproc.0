Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901242;
	b=ts7YKg8AREaQPrpF0emGdbRgpCf4lytelfefpEZ4Rn+7jaGj2ZmOWFxaIXkFd4KKIzEM
	 FkUho45+bl6mIwAi53nb2pL8Bw8zHk/IgcxNQ7hJAJHIrdoBXG3QJYF0DmE+0+OzvdSKT
	 vt4VCverc+disDDHau4r53rn62eQKXax/Yr9LVC19vdDguvqCICS0+lDwiS3uIlXcnu3A
	 QYCwQa5ePOt+T6YWiDZj3QYQVYHUudNugYe7j+3dPM4NEElhCVnyN12/ByExI3krlYAKH
	 g3O9BCFFblQJllHaenfG9vbJLjDyIk5rHN/XWIyxHNnvGGBaE6HnQ+Ac0l6weVtQyvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901242;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nm/Mh/OAv/POD7vyqOwkVX/PbJxslhKx9U5MIQw8zEI=;
	b=RHBtEN524a+601NPjj9j5iIoqk/vdyt4CG6YZl4WMIeRcdxdMUI0Iobq0ejqqo0xjzSd
	 mX2afo9sVd6V4MCqxWepybobqJ40O2PBTJfI/uljBEWzhZMNM5PyPPAwXVjFANc0ktOpr
	 tvPDMSbCeTSe5TYRYZi0sFtw+c3jsP0rilNh7swoaSNKEmN0ZCMd4TiNkTYSnJMgjO4Fe
	 n4FxVDeUpWnpZu8FuD4b8iJe56FzXdPj97anSc9g8i6XQq13EL8Jx0ncnJjVuTXT+ZqFN
	 5WX0R8e91BXzvKkXNQn7TE8jVL8zoCpd0DrigtgrV9znoo7oBbjZe7QAQrt1E7uG7eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZLnlCRqc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzqX35VB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF1A606A31A
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 11:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZLnlCRqc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzqX35VB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8582N513244
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 11:14:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Nm/Mh/OAv/POD7vyqOwkVX/PbJxslhKx9U5MIQw8zEI=; b=ZLnlCRqcr6vG0mz4
	WuBOygdMphD/RZKaqhUp/7xESepiorYwf1V/MH/4zxkpriFa17tYiYsPuJc+Vax/
	PSM+IoMoN8bnQcZ5kKj4obEMmI/wbdBYmr9vn+hYc3yWhiAeG/jN52tFWE8ExZtc
	vJ8XVFq4YQZPxBRY2NTWssTo2xQb3ihiPcooDnD8WcnndsIs5IchlUY50hBLj0kG
	IAKRDojp/yi9zrcabQEnHHeBPQsdpDFXVaqMP1xSeJD+dKNYwgjhNMqIIXWY9+nG
	70eURttE08kP5fmBFLrSNILGrqFWizgoBRhfRekROcYfpC0RWskzzbj1wrq2HfdI
	OPjcfw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3fgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 11:14:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so4259751cf.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 03:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901240; x=1797506040; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nm/Mh/OAv/POD7vyqOwkVX/PbJxslhKx9U5MIQw8zEI=;
        b=SzqX35VBLMfcB6AhKVaKw8RpY1yj1t91D3yoEpop8PjhEZnj8UuIAIHJU8SbLDy0oM
         kUahfCEI9nROR8/Swxk+4dqGkHyg94U9y0P+DER7m2ONBjjNXwRgODBEickQ+ysLITKi
         waisTpkWX+1DcsFwqUg0ig3tZPqhVE0bBOoPvtgVdR37B6OfDetdUbygFc3Zl4BiU1TA
         fLul0EwAulVx11LFGTVQGfx/k6EY+EiCPZ+x29xXbNE1Zeq8HjZOmqyZ4HoTafmK+yCb
         6zU+uivzIBe5NdDkODQGQ2mIl9AQqJaPGMWYmEBGnwhdFCeJKo0wdwWyTrJiitkTpoJx
         wN4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901240; x=1797506040;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nm/Mh/OAv/POD7vyqOwkVX/PbJxslhKx9U5MIQw8zEI=;
        b=m8M+xKmS60bUn4TcK51S0sNM5fTxK0U5/waH5f/IFDuMqt9NHV/g9oGDmnHZN6R+4L
         PYtYK97qvUfXs7SgtT800/E5I9R8MYDpUSUBayv9nCMLrc4znx+D03qwBMViU5BlHkoY
         3nv0wURjIGlVcANtFsIMhbQ1721HW6cxHMgIJoZHDW4Hf/C9ijVp7aul1gUh3psnhQw8
         FXzVAzYapO3MvCZ2QAGGBy0RyTJQAnzqBP/5VMNMknCdtkle/lTYbB2eXvMHRKxzQRYB
         KihMMa2/IPDp4mWd3FPQG3qWK5gXR6IkaFdNIqF/k/yDVQymTfbsurxa21/vvc8Whu3N
         rgew==
X-Forwarded-Encrypted: i=1; AL+hErFBo4e8mGaWO4r5GecuZC3XwuQQKkrIgsbF/cQVmoS4pOtu0FNf8YDCGEeYhRMFc+wHMZH4/EOazBxpc4iBU90w@vger.kernel.org
X-Gm-Message-State: APuU4Z/j5ppLHZpj3dovb6v5oVcg2nKEG1WQ26l3/CDf5llYdfCSYryZ
	opP9ufoV9vTruT9ugQdBQLyUtJpCY5AeI9KMdbF3uwoSft9w2lJ6OWhJtndPY0DZxT/prPwfeAy
	4LX8vj8RSrvJQhAwqRd8CAI1Zh0aNX+pclDa/CX4DlskUrxY7+qpC7YMSvs6tDqyZk1UC5LMSHr
	dy+r1w
X-Gm-Gg: AZFdTZcUH4+qTTZU+wkxnlXxbstyjKRcBaHSIkgT9GEVhPLEnPantAi87vmhqsrLYR+
	R7zgY9BgqA/oJBUOgjDueU/ZNF3YgpauFlqQi/uJLzai70lDUhmGdZ/ykWqYip+oPfELsdZ1Lgp
	ZgFQVK+nqL8X7Oxpi0l7R2AXvrMFElJfPSgvbRKBKoA1xBlrG3EQNziX3bjKBWty19+mOJxfvwg
	mrtsSY0s0Hix9BX/Ne8bGql1dSjTwz1yHefnakU3Jkn6K3rwpSVVd5x8a53NGcK20MFio818cQ9
	lIMDSXiiYCs0FoEd1L4HZbMKlyo2qiV0h3QXp/o7H+jNkvUTxDjjBM+4C0mCrfa8UfypuOqARc2
	xGu03XByfoeGPTCURSeIXfm067rQINMo5z+ePAuxi4VdPZ0JRugsypJWgIr8nxnPzFiPyt+4=
X-Received: by 2002:a05:620a:241c:20b0:949:7642:6de7 with SMTP id af79cd13be357-94ac9340c0bmr652462385a.2.1796901239538;
        Thu, 10 Dec 2026 03:13:59 -0800 (PST)
X-Received: by 2002:a05:620a:241c:20b0:949:7642:6de7 with SMTP id af79cd13be357-94ac9340c0bmr652456885a.2.1796901238902;
        Thu, 10 Dec 2026 03:13:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66675a7dsm1654404a12.34.2026.12.10.03.13.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:13:57 -0800 (PST)
Message-ID: <85f45c2a-28b9-40b8-b3b1-909eba901329@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:13:54 +0100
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
Subject: Re: [PATCH v3] FROMLIST: remoteproc: qcom: Fix coredump segment
 addresses for relocatable firmware
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261210-adsp_ss_dumps_parse-v3-1-bef12d250bf8@oss.qualcomm.com>
 <74cd36af-b763-4cab-99f7-39e59354ea8d@oss.qualcomm.com>
 <de68fc46-de8d-4d02-8cf6-bc1e23f03cc3@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <de68fc46-de8d-4d02-8cf6-bc1e23f03cc3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 9zLGC7H7QS22jBl-fHQTvokcx62yK2TB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX/zFAcPiBuQEg
 9TZOqxM7vmCQYH4odYiupT0NmQs/Wa32wW4y3F/1VUZoxU1Tnp2KErNY+Pnh8uAUTTIX5VV9tV0
 JBDRkAtDNe7r1e68I+AicENSk+fUwTc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX/RsUYpR9ivcI
 QeHiE52SfT59acqegRgaPNpu2UdToqhYAykS/jn5RSU6a4yMbJihKWviKiWANgSO0uDccKGRhUJ
 iTknrCqeZ7yRkmlsHNAUDmG+J+PwDdQZLc9WkItAjQIftoXyUsItxwXDtB92Ska4Z4B0w6R/P3B
 RIK4WC9i4pu+Z9wmFWCshQ7jNQm9I5aLN1aZrrfcrUDhY7M45DjMIxad83VG4KApOOPdIHlQLZ3
 jpkBqfl+8BDIQH2pOWwA2r9NrRZ2yO13KQxJsQz2pToNKu8JSjiI0N3DDVt1xL7jFxvzo7SOlkb
 IBUHyEKwO5uvW3OcoMn51R91DHRIpEfPhv3cLI4P+fGlupGTFVNxbmC9weCloau1Vi+X70PDko3
 URPmW3Rtoj5T8eS+7BhIrJqo+QdbI1ThAC6hFE2oXmN+nw37ojX63fn4XZ47+qwydhUeasppnhJ
 Hk+A8LanTj9jPmdYmvg==
X-Proofpoint-ORIG-GUID: 9zLGC7H7QS22jBl-fHQTvokcx62yK2TB
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a8978 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=cNlE_ZmZKWmDex90s8gA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100044

On 12/10/26 12:04 PM, Anurag Pateriya wrote:
> 
> 
> On 12/10/2026 4:29 PM, Konrad Dybcio wrote:
>> On 12/10/26 11:58 AM, Anurag Pateriya wrote:
>>> For relocatable Qualcomm firmware images, the loader places the image at
>>> a runtime physical address that may differ from the ELF-linked base.
>>> Coredump segments are registered using ELF-linked addresses, which the
>>> coredump framework writes verbatim into the output ELF's p_paddr and
>>> p_vaddr fields.
>>>
>>> Debuggers rely on these fields to correlate segment data with symbols for
>>> stack unwinding and variable inspection. With a relocated image the
>>> coredump carries stale link-time addresses, making post-mortem analysis
>>> produce wrong symbol lookups or fail entirely.
>>>
>>> Register each coredump segment at its actual runtime physical address.
>>> Update da_to_va() in all affected drivers to match the new segment base.
>>> Apply the same correction to the MSS driver, which open-codes the same
>>> pattern independently.
>>>
>>> Fixes: dcb57ed43d9e ("remoteproc: qcom: Register segments for core dump")
>>> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
>>> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
>>> ---
>>> Changes in v3:
>>> - Fixed incorrect rebase of the earlier version.
>>
>> The FROMLIST: prefix needs to go, too
>>
>> Konrad
> 
> Thanks. I will send the same version with RESEND removing the FROMLIST.

Please wait for Sashiko to finish reviewing and address any comments
if they come up.

https://sashiko.dev/#/patchset/20261210-adsp_ss_dumps_parse-v3-1-bef12d250bf8%40oss.qualcomm.com

Konrad
