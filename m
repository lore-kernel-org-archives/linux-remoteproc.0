Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832992;
	b=gnOJTgvLcdgcCkniUmiN28E3ZuakZTYA47eLMHfvGUT9Sxdm47C+zMxE0u765H9krpbT
	 u2O+okx0CDcKZjHvt+xZlqSJwFBqTOgSrFes2kBdHYBM02gGB73HR/kFq6fIdPy0pzj1G
	 eWkjbixWom3f0aUTuSDUpeVh5+MeevAUa8bI7rXRQIuhg89tW6fRUDDE+Ey9x4rXQsRvn
	 ht878CMSlnoanHsMZ0xHVuneWChEQl8YR82M8Hy/5kCB93XinchhDqxvQS0ayhg4LgN5V
	 e+J9OUj60YPUVMF2TWcMcMm0dcCL2a+25hr+BiXr2NrDBU5g+3ChGLE4gpYHs9XMl9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=;
	b=os1XWm7QYJVviqtb7AAIACQLbIwtwQskUaFfKv2NyFslpoSWxPeOxFFxibXVk57Zn0dK
	 e2XGir3hnCkXcjOXQVA8fevoHRDG8ksAoJ3gLmiqkbFL5JIYwYCvinfobgx6IXgCnf9Uy
	 1BznzGKLzV423OuCFoOIJ6Somfy7hxNL+xJW6UL/LOvICGCDpPA9Rgvr4MFmUoVyJGWKF
	 BcYlLjfPW8FbExXG6uDmAEgbOYwOghuvg60IOJtjbWbrIJXepzqPD4JLWdmf4ij5PgWN9
	 5E/q1bCaqtJ3GrdTMgvJOBjZbPnPKLvHEz0ZPvZiFvWNfLs1S76BK1uZE0Exk1PldNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=khOp2BHo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftokImUK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C31D606A330
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 16:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C31D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=khOp2BHo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ftokImUK
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FvYkO3088203
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 16:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=; b=khOp2BHoBm5mQrRh
	F2T4rVED3bAkKgzqOCOp5UMr+Jh2r5iMxf91NbAtp1jHrKbEtOrMqNVmUaq8TIlv
	9GERcUU8vBLS+S2EKgHnptT+onpvGGaWbW2zgneqaZ0pJkA+ZGr4aUsYqiRx9BVZ
	xY8urhOIhzHK5oWc31Rr6VlKcgIIdtioWuERTl4qYZPilvdWV8yAr13RwXbO7dCQ
	ylkdyknQMe4iUDGJR2PI6B9YA7G2Zk4c2swY5k/tr9YvwEGYdk4iexNBHZm9gyyQ
	kVmHgq4EVPOjBJy9rMJBkWqHvccT4kCALwdWUtxGS0gnFJhEFIN8QzyROCrzgxwP
	cSzisw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173tkgu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 16:16:31 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db0636d859so55204137.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 08:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832990; x=1797437790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=;
        b=ftokImUKJVpRme2TKaZuqSXsj3TQMgfEt9pyVkXq8pjgt7+1kiTwFdA1iRCC2qIxSx
         BHQgja92rraW8cStEtQ+LFUmNPR6zTqLMral2D/pNWFqmwm/AtYWuW7h2hkiwP8hbN9s
         VXScU6UiQOt2102FFOwtnRs8QPNmDOsQHYCpC4mTXSYBZt1K2hED2FBlN+lbIYquSkpq
         65jgBPr8qR/BEmOoSGj8scTomFKH/eagrawfPJZprB19xxUKKDVm5GrEKYSz3WcApNrM
         XuGTYyqGSfO82E+Fx5WGIe+s1RE19Gd9xNw+8oUCWrSWLAjQguPw84NxAX3BgLXYPwaL
         Sm1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832990; x=1797437790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MoFT7kYrwmc1rbyP29dMF4Al8/Swb7rXmIjdgApaUkk=;
        b=synG3gLmwqPUNeXGoQj9zM8KVdZNROkpUqT8MeZ+AGbpj2m01UF87+Ps1EBII20B6L
         22GcadloIAPKKIPGqqCLdCbxdmiG29gKVt+7yx1s7+kW7U8NI9aEyJuyx1T7SFwbpeoQ
         NLcynSNZZFPPaYo2wkBOGB+K77zFF+qKNZ7KAYXw9ze6ZchNoS3Vjk70CVFpJVZP8xSV
         FYOojJ97ElMLxYDcuPRBDNWlOi8TZYa6+s2FtCiuE0zLvj0eIpCwtsXe96vP9GJHoaGO
         rpwso1BkIo/dgv07f5iMyqcguDYJ23DqeTO6kRQUnvPW+5ppfNlgnGpz1j9SRIpvrEd3
         onJA==
X-Gm-Message-State: AB4q+uFjP9d5a5yHQCQ7/fP5VDOR2N7icxYnBfo8oMYGswT9+WXtrlaB
	ecjP5nUVuZKBaRcilRTVd+4g2yPo6t4NiOkoXixDQRNnISPZONTPE0F5jqNQ0wz6Tu81Nb/Iys0
	Ih5k2ykL3Nbtz2YrbLS8Q9Y7lIw2xHeZrdeKNBOPESUJlaA199JKyHo8I+XbK6zT0qKPOSLWv
X-Gm-Gg: AZFdTZfVl5ueKuGPp1+T7hHq69N2ejbIAmu6LjXsId4OgXWIGXLMDvGdskY2yCKvVma
	CarSN3jv5JJ+AS1SFvhsHuOqaHiJZhxdcHwDR8ON8Xn1e8MHPtcSq+NpsjWpI30Kyiwph6dF6O3
	YZ+rUFu5IOqhHAl7cJZnxnKFkiHtqjYkM+AngzWkfvaMEMr90smPzpa05Jf4h0bosOYjujrtj/N
	/iGrZETL/oU7OsbekwyK63KUbD57+WB4KucW/Lf5ESGjMymxSK2VJsSK1H62BeJLtvKlP2qnwbJ
	NodYiYLruvgoWUdMCsBs5o89uGK2Rv8HOCzoLSNMbYtt27yBOrviKLsvCJhsDnoBVPbGiPpW/kq
	hSdlxJ1Mh74j9nUoX12d3whP0aWFX9+2ybFO8w6bhfuAJUJuaxarsQr4pgZuMk4GBEJz2Wg==
X-Received: by 2002:a05:6102:8381:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db50155984mr996979137.3.1796832990266;
        Wed, 09 Dec 2026 08:16:30 -0800 (PST)
X-Received: by 2002:a05:6102:8381:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7db50155984mr996918137.3.1796832989716;
        Wed, 09 Dec 2026 08:16:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm803268a12.4.2026.12.09.08.16.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:16:29 -0800 (PST)
Message-ID: <42c6055a-5eac-4927-84f9-e1ca497b9b84@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:16:26 +0100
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
Subject: Re: [PATCH 3/4] remoteproc: qcom: Fix bounds check in
 q6v5_wcss_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-4-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-4-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: BAj9f1tGuxY6z159ZE58EkybilfUmGvU
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b197edf cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX2LxVlqDuSuuO
 wN4IFpaSe8vRKeiQTvJAK84lCTcRe2cAyOo4qknEeIj0yYMzhF197cV4FdkP5aFQM2NL04n4jXC
 eVujn8GCAFeVlXY909yBFUHHRWWVh7g=
X-Proofpoint-ORIG-GUID: BAj9f1tGuxY6z159ZE58EkybilfUmGvU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfX9wZlaJn+LYBa
 fNNQgEWbjB2iDYe3xF/tjKfHU2rXJAIKhdnS0FfknfsE5gj4WtpiBtXwmL3+To7wj6merhz6g2I
 MFr7DkqJMLzS60Mb9/5jdn21RnvKbdeHou4Vz/WfZIRo6rGPQeqXPrdJ1JZo8TMLKeX2HpJgzJB
 AVkXG5YCqucGTSlswaBIbXKuQcPtbG0TAkkrB26BNrzd7mfphKT1jChJPYeYsJHDGwcDBEcfGWl
 EXkJjMPKxmWYuB5EXBibp3hLtegy7BsL736b/VODwNlrVbf4ii1ch5aNGg0s1XysXrtqQtRu3zF
 IgFa9J61eSYWBKXigDbr3Vi7iyMRtfeaNGKIRxY6V0G4yzZqHPjRZKqVZLhupwuh/cF2a7ZcZjY
 gYXVNfbVk+3uQiNExJp9XUxNwyfKF3oaz6CbzYfIGXRBuZxuAjNcIyAWknv/KUYB3HSymSha8JQ
 s5hzPyaob3MRydJaZBQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - wcss->mem_reloc and stored in a
> 32 bit signed int, while da and wcss->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> wcss->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < wcss->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > wcss->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: 3a3d4163e0bf ("remoteproc: qcom: Introduce Hexagon V5 based WCSS driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
