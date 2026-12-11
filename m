Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001648;
	b=kza5FLV8OqLBENJXgVfu989w2h1COmdTomy6mW9OL4ftBDG7UWp5EZ45IzKEbk+KOi9N
	 vdxJOVi6wV1Cy5t8bfYBczxLNqa4wtqozEjtsAxz8fwdZXVPt5z2UxD8cn+rSl2U/snLJ
	 fGQEPKEte4PrtJdJAQzwx8NE7WxJQ9UUmxR1YzdgtlBpLYfmJ1oqTAiN0tspynXOthlaB
	 mCQi2tlYraLn8AkDpVbulVEhl3N2k6k7pk/jdZedHIprABT7CH66RGfHWm1eYcQY+oQK7
	 qJKEIRpXKNFlYrSQ1Ji+5CQ56YuYMDlkovzCLXTnkE/DYOYzl1nOqYRYmywRuWPEGFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001648;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=;
	b=BFZbvJEtViDoe1Injw02IfUIWuyezLJiNI64ftAhDVh+RS2lraJFgJMMMjphqolLNJGo
	 egbtQBliJXgnGAf9lEkiGEn/KFwPUK4oASwx1L/ROHiWgTBh3XHwZGyjc26lYotX4FwDU
	 eHBe1o8YWGijpqN9L5DhI9B0mBeUJOWbxw2aGFknz7A2BMWQQrFrOlQfJRr2qORD/b+xi
	 X6dIawh+awqIlfGVCsVvheGCwRcV46EFQenvTXZeqXnC5pnsklvtTsajc+3JYYn94w6V9
	 eyDr2SZb2Y986RmlE6hUbLeoAVr2u/jKvjViTLNQXJ42PZ4RD4aC7s8pukA7TSi5l+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxupE4Qy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoIsjqRm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D972D606A32D
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 15:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D972D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxupE4Qy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoIsjqRm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEviim3932346
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 15:07:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=; b=mxupE4QyNUZNLn1U
	P6hwCpbA+thoDdMyLSK86vSw9B/YASPBgIpZiVdqYjwOgbHwKlTcoN9g+/fBwHcc
	xZZYwVyhT39H6cZum6L2puG505/8K8Xf7x66WvsE1sZptKDm+wDUL3uPCz2uT+YX
	GEvhZKybfFtyzVDafGAw895pj6jdGc7I/Jfh5JvAKozJXT6lSn+aWxAOpIc6BFJu
	6YGz6is3VXBcrfBdWzZMSoYDuZGZRLqb+WJH/kF5W8kpTpVtz/JjKANEEMK1wwnp
	fDyID3AxpdjlMF8MyjrSeT/FLg7CyVybb8uGbQfitBXHNyAL6crxB2IPaHNk7Eok
	nf8p/g==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgkd7r1b7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 15:07:26 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5727556319eso28707b6e.3
        for <linux-remoteproc@vger.kernel.org>; Fri, 11 Dec 2026 07:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001646; x=1797606446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=;
        b=HoIsjqRmn1sQe0PZ7HrIlCrPxtlkFFcgmH7yLUDLO2wC/kAz6GJMNrdiWLOygBLBFw
         9bX2bckWV1am/mIY2dk5le7d0i5ulpzvaKwfyMe6oV7Py0/usg0cSCgIKH1pGhBPNoDz
         6LE3hdwfwWj0uvCg6Vrke//5nnY3Dt8aes4HNp0z2wS09CnV/n/O7/Ur8o7cw9MfxUZI
         PDGjCO5Tl9ihKGIYMurucWJ579FX4zmR0d09OPj3JkTW1vN9owMopHYT974rvshJc9+k
         ijW2qtzz5NxXuS003736mB+i14vvOJWU/Gau1a4ArHbOlqUtkXZNtrdBVHUki7e75Esb
         jB5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001646; x=1797606446;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=;
        b=ByJGJHtHNzyYT8dOhC56ZYK/uopElSNhf8ARtYNfg65REndcs2Cbq2Ne7Cm87jJeQi
         PpmUnaFAySTi+3L6WmicUTEMSYBgMX3olyILH8FwJFrvNfO9nTLwHvnnJZaRgpe9ZxfO
         Ju3Q7gsg7plLEk7d0V42zzEMjFMBLvIhV1mFL43/0FHWTcTWjhtGQhFizo4U2BFCTP4+
         WtEwGkjCKJVwVus+s6FPG+4gEyHPmWScbZJPbFPHsRFKIuxTvVRYxfgFoselu3FQY0nI
         7F9/tnlgAWDLKyJc1nfXp9vLdM2WadI+PZI0fz/zH5q0oFNbcBhhD9g0X1h37SZmujfJ
         fUwA==
X-Forwarded-Encrypted: i=1; AL+hErHZz0PaCsO/m2x5W+8RGMJi7QaFIgLZaa74/+5VaLsOYVHt64rk2YmUrE/STLm5VmoKhvcARlrr6etw+nhBWqee@vger.kernel.org
X-Gm-Message-State: APuU4Z+iAMI4J2t1UPvFOPuIqugFhfsKtQNUNeJJH2qZc+BFCj3GPVv3
	vyHVXrpwBQhPUpHKSz5PVSnkabLqmQdUxA+nBNu4taLjXwIxRxRXWjun4oxlsBJzbtVHkryxgFO
	6j70+evYorwFoSo53LFVOHYIDmN1B+KXIs1abXBoxvG4kCdLAHALrYgbfmkRMeFVyAH/CY1qs
X-Gm-Gg: AZFdTZdZOIrCk3oJ1P8eh7VSqs/j7nw2EahWPwds+AxGbPXKvDdySYlzX+9DZ19oTyx
	5kuMJD5AY1Wo2lodBbh/XD+zcl94XdXrt29LeA9+0B0/4BSE1q0oLVmX5ZDv3LUFLyaSsdaURn4
	FFDqdpvHArCL/TqC2RrM6A4ZdMlICMP8ceJIPgzgTN6LKfiupeSmylHqlA2h97Ip03gYp+AtFj6
	oBfGCTgP7+eyn+yhtoljx3j/iI5bSK5sSP4xnVvvE8S/IB5eFaow41pyN2vOplfQ0ymmdOkU4OG
	9mwQ9/0Q4mrBdatO9Z0/aCFFb9iIKD4yZCFyTCmXRjqg0xFsc3HiIlF6642CAKIMqpHYQ3PqbMp
	Xa3MCPb7A7Z0artLEbIGJD/Sa7Lhg5jHI076/+nCJJfyeZ6x+dKv4T1805sN8QkyUemjNZm4=
X-Received: by 2002:a05:6808:3d87:b0:572:f9ab:c2c5 with SMTP id 5614622812f47-57fc624658amr4030518b6e.4.1797001646081;
        Fri, 11 Dec 2026 07:07:26 -0800 (PST)
X-Received: by 2002:a05:6808:3d87:b0:572:f9ab:c2c5 with SMTP id 5614622812f47-57fc624658amr4030450b6e.4.1797001645464;
        Fri, 11 Dec 2026 07:07:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0995022sm90535666b.31.2026.12.11.07.07.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:07:24 -0800 (PST)
Message-ID: <5a3b9e77-6597-43dc-8e89-4d039333149b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:07:22 +0100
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
Subject: Re: [PATCH v2] remoteproc: qcom: pas: Request stop before tearing
 down GLINK and SMD
To: Jure Rebernik <jure.rebernik@luxonis.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org
Cc: mukesh.ojha@oss.qualcomm.com, val@packett.cool,
        linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261126124207.2665762-1-jure.rebernik@luxonis.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126124207.2665762-1-jure.rebernik@luxonis.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX4vzox4qVNvYW
 kQhPdCCMxoqTss1sWtD9SRBWOI85+VwE54lksEm4prUSNiu0CaHl7GApgiALWij1JPQUAfIdIjK
 HpnouY6/LmoL4ww1PVUFhxggQyvrf2s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfXxMYrx5GMj0Ml
 +HMDszbgbT6cMq+IpUr43jsmElzZHxNdUaBrWjWfkK0UjsgjxamKJ4Y99wjkUoJHJE3WfXvzc5M
 hjS7UOQTb/4aXfXbVqWxZIiwTE/fFuvBPdp3uW4qdTEiuWlZSGa14fuUmvPpekLGik3VOpfLtiD
 HLTwLLdUAZ20gKnD3P8ENOrIGHydJGB606rZOSbM4c01Z7DgaCysIquf17jiJrbZkL1oC4a9rmS
 L4cbUwjhX0abx3Upaup9D19mELHN9OFLrMvMyJ9b8DIEVDZDjFldboOxRnH3HrU8zPpdPu5yBaI
 /0ZiSWXVsuBntfoIPKzk3YbnaVx2Lc+mB7WMBk0UlLVV+CfFHOPLfMTYo28OaNWmjWJ5KTrvEZp
 pVIwmcOK9Enxfon3bpYw1Kwsz2DAUtKo/ePo6FkdanSbX7RCI/kXvmXTBONBGipNT5H8u7M7b7J
 tzsqZd7jSWZFxj/LUZw==
X-Proofpoint-GUID: WkjklgWYMSI9Q4LupNVdInHw6rsQ3m2g
X-Proofpoint-ORIG-GUID: WkjklgWYMSI9Q4LupNVdInHw6rsQ3m2g
X-Authority-Analysis: v=2.4 cv=MJf1C8Zl c=1 sm=1 tr=0 ts=6b1c11ae cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=AJ81uizOjVZtwfvo78EA:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 suspectscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110060

On 11/26/26 1:42 PM, Jure Rebernik wrote:
> On QCS8550, a crash of the ADSP that the host reports, for example
> through the remoteproc debugfs crash file, can reset the whole SoC
> instead of restarting the ADSP. On two QCS8550-based boards, crashing
> the ADSP about 4.5 seconds after it had started reset the SoC in 19 of
> 42 tries. The system stopped right after the recovery started, nothing
> more was logged, and the SoC was reset 6 to 7 seconds later.

I believe this is correct.. and a number of my agents believe so
as well..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
