Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225215;
	b=Fpgn4GqIaD0dteP8aTSe88ZNJOzqDX2NfksX36bToIml6ILBgDnv6KqPMkuCZg7rgDT6
	 ZT+wCZuN/oTYrnAwMBYgnNeopscKfbFf49jleTlNwqF6UNBfkGP5wr65/avhP5HUvz2L5
	 /ppHkJ0kuu+8BpOlwYgocAmpIltMq9ZVU7kAl+5un5oCXsTV9xfCQc7JvVmjid95QUNza
	 MI+b4Un9YmVeZINvE0Fp8fZEWAruu2QBuZW8lRpe+6dSEOgAManZh2li4qUER7ZlQcajc
	 SDmqClxr+J4UFkegIVyphWAfPR9alU2m8Lin5p3ybjF8U4dY4NocyZ1Qy5PXMgNDhKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=;
	b=zH5WnHH4dE1l8ArU65MOPp9tzU9FK2Ysu5jDHSFwbKppj4BXZSLgkxESGpOvm3ksUrJy
	 TYdHQRpU23jPQkhWvjVH9N/pP2p0WNcrkbUwidj8fqcsRTg9DM3fjqXxxoay7s+M32qAg
	 MPkZGYqWdvZ1YugFCGuh60XglTUKjMqz8iciHuGOfrTwBIVysCtEV/QV//5n+rNFgo7hI
	 vPa1ijYfurtdZ52YsZmJNNGr2yuC1fTmCZ4PBqtFU5Z/GDDO7XlcHLQ/HuHKS3B6/gPdM
	 0HgbD+s6+mp1Ioiagw735IJy1kXNhzuL4psY9voASXVP9winEoFYrZwJwws2xNu6KRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EzXM0Vdi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TheINbPy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D85606A325
	for <linux-remoteproc@vger.kernel.org>; Wed,  2 Dec 2026 15:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D85606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EzXM0Vdi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TheINbPy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQF9c3230072
	for <linux-remoteproc@vger.kernel.org>; Wed, 2 Dec 2026 15:26:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=; b=EzXM0Vdi0y8wM/4x
	a20zJNkmCSQAQu/Au4o5KbYKePcxeUtAqtagGD+sycIzsEDgW+HOYMWn6pkpGeyK
	1Vb7FCS/BNuRNYxLMCCcTBrQN2d8z57pa/2o+2sGd7uI/Oa4BqVf3oc4Kni/gk6x
	VuBcMf4LQbJqGEyo7ma3vLarPxLfVk7aUeNNweMADJ64c+61aiibEmHK2R6gfSZD
	mLNS/lj+n158tb8nqGCzwRCKvyFqJH6067WMV7HYcXsiR7vEDq+DYOGKZ5wHDfCN
	dpTicLydxw9pvlzECbrlxjSKfVfYQAe0oV3T3SsdneUmnjLq48P2875SW3STC39+
	rMnzWg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3khw5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 02 Dec 2026 15:26:54 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so7923866a12.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 02 Dec 2026 07:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225213; x=1796830013; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=;
        b=TheINbPyb0jetEdzC8hBzhWkvDWUzd14q9hBRVZOHzBrYJuV6Go6q4ryGoRLraCEuO
         +zWa8tmpZmZ2h8ibaZHfB4cwO+qlG8VEbw/BOkC8AjIZBdF6ML82YvywVBW6VKXPGyRC
         Wr5Vro6yNEBcoo/oF/W+GHtPufTM/5qCudOS6gA8G31Sr84tOIZ9kjUzc5OA3ww9jf81
         mNoZuZE6uju9LrkS4Hc30yHNlYqM7QmpygeUa1LH+arPi1i8Hh+cgSS0of5DgmF6ukeP
         NWMTyanxA9yLLBdoS1gx2OJwCZG2MWs/pQD/56Subc4yOz3cPoH99IbwBdwO0I+Vbb7a
         Pffg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225213; x=1796830013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceLendob0CEHkbZ7KIxlONvQyE/JFkAH3gisGk8K+GA=;
        b=oC5shHb8IjBzXUSPrQTG9AXuYNro3UG9gwDQI+yOxGyUnqVwlAFMFPMBG2asLUSpLP
         KpWpm3FmKq7FBAZtqe2vwVwmEuq630AiZ5euoCfL7buYFXFo54k8rYn9nDfqn4NPKjFW
         bCYN2Qz4G/MCNmYJ22Hye8fdG0GDSjx/0SY+ae1OTDGrhDXauFk8KXb6/LbxeRwUY2fi
         yjBBw7oa+ix0tPRNzFv+qxsRgOy222fz/UmaMSJSC3yzUzuzsQDb7X1NAxxzQZjGEEtA
         ZtS4clA5sZHwG8+irW1JhiXs/u38G0ZUImpD7xY1T58Mh9J1VdJ8vkxJsnnqwpdB6U5W
         Z2CA==
X-Forwarded-Encrypted: i=1; AL+hErEzm/DFlr2sTu3KWpDzfMpSrHBK5jBvAikPxUwLRrBNu+YJ2cwDNFCnPoXEqwQM7wrwrTsSsV1761xm07RpRVsn@vger.kernel.org
X-Gm-Message-State: APuU4Z8stLVaQuvfwCC0SRZteATOqdoKsctbbQFRkonriKlZYq3tq2GE
	I51nd1LakRY2hhXJDtNfRn0oP3llfZ/YCfR/41h4ihdufbDGd9BBY+EiWAB2CnVwemBEU3YFSvW
	YI6CZJPdQ+AtciIA9qzgyM2vDXrlRjWiCepKUxSSEAl5fm8WTN4jY/ZaC1pbdkE0rjR5jRU7w
X-Gm-Gg: AZFdTZdOyVA0Kbl+TCGomInFqAscG4fMDZ7umQE8ed8ace/VdBcA/FYMrtGlCoFwOt1
	FYrD5GQj1ui/cXKeo905l9eFP8cbQPo06ShyGFAOijtGodarUXBHyRfI95o2na5B7KPuz8gqFZ8
	PYfY6vN9f14jOHnxi9MlClvu5ahDRR3ORUr4J+UfDP5bi4iDGodC7g9omKV5oaI8v5Mv5YP8k/e
	1P3JVTmPdqFC1thyoZFhAR9L27U7SN2qOlGlRR6Liafty0WQFkf4up+ckAFZzPlb4v7u6oSXTbX
	DeBetUQd6tvlAVZ6scd/hmHx+uHYZKm2Kb3W1GWYPs5baBmIZ3Y5vOIoJSBCn0gkK/orueLlo4Q
	BrhxYfNq6pYRLMhm7hg02SSCXUiTsOhXnX8xIm+7mKwk6BNsAwo0xL468WO70NXVqfL4xzA==
X-Received: by 2002:a05:6a21:7a8e:b0:3f8:7d30:49fe with SMTP id adf61e73a8af0-4014e64fee8mr42920375637.51.1796225213042;
        Wed, 02 Dec 2026 07:26:53 -0800 (PST)
X-Received: by 2002:a05:6a21:7a8e:b0:3f8:7d30:49fe with SMTP id adf61e73a8af0-4014e64fee8mr42920340637.51.1796225212571;
        Wed, 02 Dec 2026 07:26:52 -0800 (PST)
Received: from [192.168.1.7] ([171.76.84.208])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8db19a1e4d8sm1978238b3a.46.2026.12.02.07.26.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:26:51 -0800 (PST)
Message-ID: <f95e068b-5399-48c1-8f49-ba78a81638b3@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 20:56:45 +0530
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
Subject: Re: [PATCH v4 0/4] Add Glymur OOBMSS support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
 <4aa6e429-edc9-47c2-b63f-13fb6f34007b@oss.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <4aa6e429-edc9-47c2-b63f-13fb6f34007b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b1038be cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=OyzArudPuOgJlSNyNVsO4g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=l1NJMO6dMT_wKzPAuRQA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: qHqXM-q3oEE1vNav5FyjCi_od_zw8Iiu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX0lAmcRbT7iXD
 seoopHeeQtD+Depdps4d9IzMpDySNdhbNh3Q8jJvDxfzrfsiygTVQfwTx+2/QQ2zKjxi0spG5un
 anaSHPnWIeZYwT6KBsuWTXnuqC/Zfus=
X-Proofpoint-ORIG-GUID: qHqXM-q3oEE1vNav5FyjCi_od_zw8Iiu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX7q+r+XsbzFhs
 uzHfA6bnKHzg3jvDBAQmh7Nd7mfhHwlz7VrBWMOZ7HKSrQWNcZAZEd21BNRzFLf53Tj6xzQIJA5
 lczXek4cK0ZK16ZsOdP2xEA5Z1bbq6y6F6NGAz1UbWPCaQTZGmbTcjSQSIVBtExgLMpDrHEbXxl
 SdELmdP8NhEKzh5ESXcRxRPhg/PFSqouGuCFS2jJGPkZ/Z0EGUboZSUF1bZs66Wdc2sSE6yqjjQ
 6/VVGUH7sK/F3akdYXxuBiMpSMbtiJ1zv7LI6BKnSmtHD3liQVMZQhMtqBJKN+BAz+xnQ71m+rn
 1aJ8WxO+gj/kld2CxHhhHAyepOwzVlT0IwAs2VsM+xHNESoxsyKn4SdGqlOKdnkfjXs7k8ugjbZ
 ugQjfLwAX2uduHzUbT7gqBa3qXq8GMDQwGuQW7nqlmvWa4ulg2nvOlLlqpzamKpyGQCxitLUzsu
 S0+6TBP9407/cHOVNCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061



On 12/2/2026 5:07 PM, Konrad Dybcio wrote:
> On 11/26/26 8:13 AM, Anvesh Jain P wrote:
>> Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
>> processor and consists of two Zephyr subsystems:
>>
>> +----------------------------------------------------------+
>> |                         OOBMSS                           |
>> |                                                          |
>> |  +------------------------+  +------------------------+  |
>> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
>> |  | Primary processor      |  | Auxiliary processor    |  |
>> |  | Primary image and DTB  |  | Secondary image and DTB|  |
>> |  +------------------------+  +------------------------+  |
>> +----------------------------------------------------------+
> 
> Sashiko has some lifetime concerns
> 
> Konrad

Hi Konrad,

Thanks for pointing this out.

As noted in my v3 replies, some of these lifetime and error handling
gaps predate this series, and the secondary image support exposes the
same paths. I have addressed the issues specifically introduced by this
series, including the authentication failure unwind and coredump segment
registration.

We will address all remaining Sashiko findings in separate follow-up
patches, covering firmware cleanup, shutdown error propagation, and
decrypt shutdown polling.

-- 
Best Regards,
Anvesh

