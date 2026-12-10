Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916646;
	b=R8ehY7J21FMNr/OiQEenjVVouYmrdBjhVXYMY/VBFVoWSxDz5aCsvMGgtJFtprn0e2x4
	 zr9gOuUZWPcSYduTSb6147LN3IAb3Rc3ORcZuVnYTi5AkdLRLWehpL39lkeScA0yHuSj/
	 JioJRAc4KSrvbFnNgr6L+j7HeSjkwUsNO2anST/oWdhcoVkTRX8zhnXisLuf8hiyEUOpU
	 OxU28IszPZ0zJ6VdBqNbSjYWOgQvaHb04AoSC4DPzSfhiI6rUJwzeYoI7OheAf3T6RTSB
	 CcnIakeTspbNNaY0no55mE2FjLYIXontimdrqo2na7WP2TgE2KO/K0UO86Ktgnjvoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=;
	b=liICUaUG+4OCPnDRtnc3izN3JovPNOoP24mLXEkzZaKtTwZbMrTsKv0g29C78Oi9QvUM
	 99oUZFV0t/bzijiRdjRARi3ea8AOjHmdoMdX2K/25/3ztH8qqexuHawiknSj2ludOup3n
	 GRnXYc0QQzTnI0SNAnxdkIVFHgRBNAZm1ikvGc6Tm90OKHTioKG8tS2OD3UOBCFRaUd/e
	 sb6uyL8bZtXkCZeUFb4DZLuS9fZnll/I2qhitmE/VJzPUV/B6nkCE3mRgtQBS0sjnII0e
	 jyFotYPNTenIWVAN3zlglzIFqWmpCNBiofB22wJtruAjTzIgZaDwjh1rKzBL6aUBRVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PLoEVw2H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYt1VWsP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6DC606A329
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6DC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PLoEVw2H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYt1VWsP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWZwU3227372
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:30:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=; b=PLoEVw2HgCs/CAfo
	6j8YYqVzItutNFzCBPpxbTt4CjZRcw7GGptm7jIcYOr7tRz1dlZQZtlnAKUkzFNP
	rp5Qt5j5YpwZ+I1lTNPLhiky0hHS6SQs8knrHw2KFFSolXayhdhnlTPWHFWT6fny
	llxYpWRZHVqKEnAhl/12JGRA/FEtALb87X+KFRBeqiIWWeE1Hqxb4Yqn4lpS9fwT
	EdHgo0L6YMf8Lujpox96hLL7GiMoMDUNaT9M0p47i1einaSHae8m1dHomrVQAQlD
	EtBIaYkkM6fnY08/jfU2kVhliWI5D8L9/aCOP+K+BrK3ugu2diFqZUk4Y4HntnAj
	NCsyPA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg8904-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:30:45 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-77f133855b9so139217137.1
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 07:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916644; x=1797521444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=;
        b=FYt1VWsPedWlXPT2u1adftqxUbGZpga0wDJmVccMMDbmcdRUh0v9l8qVbry05nKtp+
         UFB9F0WRE+WRswJrJJSHKr/auA59E5aOMjSPHNnaXLgwKD0gASmx977oSBDKGDGHmxfh
         0sHm2EKLt7zAPI70BJGWSxxTbDLmn2Nf6oY+tRHhH6HUm/Qt++XYBZMpZ6cYEstldeol
         uGirRyU69azuviRgnIuLlPatG+MQGj3zJ7QkzaC8Auh2YcWF73QqpthPTB/klFTQ9NA5
         xE8JvDvgZKwF2fIpkB8KRFIg5z0hwup6P8JxnrISZpMpZzPS5w5nS/iX+jA+hoLiSfWO
         vk/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916644; x=1797521444;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mT3Q5dWdk6XGDCvUwafeVa0+vXwywlDa3ywsjhvUalM=;
        b=crlTkgxT8YK2MHL/BrEnvHOoMoM/sqXNU3V+Ei3FBahspkumjRFb/yLRBbZxnOAy1i
         G2NJvkj8JZAu4HbX2DqQvtZLG1MUdvpj2EaEVL7tyGbLsEdTQiWSY6Y7RkJP0WbwXtKp
         5RSou2HA4AGOcRNnwsFtX0stX4bR+YuYqkvGsGMlUYZDLMuLyDFuxed3aKVY1E/WzMU9
         kVDsGDhHpA7n8a5cO3aKyFiFoWqz7w4eC+bga12uqNc3K2f6JsbvIGZkjYPgu2rjk4rJ
         psiCkilznGdNGh7uH0KMQJaHSkkRzwiRhBlLKzf0xmZ9UukZL5RZnPp9laOImScUwuw3
         +87Q==
X-Forwarded-Encrypted: i=1; AL+hErH7t9izjaLrP8pIKlu3QaWVUdGw4flM5/68lRcKIN+BV8dy7WlSbDpXMWjwJBW5IjilMBzhlFLPSN8HhIQO+bi/@vger.kernel.org
X-Gm-Message-State: AB4q+uGrnevElNA35Pgj8OaDROUNwFygcddeA/WmZcAgvaYm0+Zqlx5r
	CVHSy5slsaUEDtlbx5rudG2wPlvEBeBp2+/mdJ4q9HrRC9nG05na64mS68sb7Mh6eEuH7mIOc7M
	H39KrPqjifKusETFB6GwjIvZ1tA4hmGfXoycMB+94oW9Jt5+qImOLdKMnSATK8J9GQjGlZnOR
X-Gm-Gg: AZFdTZdELRaX98pnK2AunqsTwiNnlY10iV2jcWBD30lzKdATgvfjCSHXuKHhrplUM7b
	tANpo6VU0Oz4wrg96gql+EqUQ+C/x+y330E6XKyMB+z/07oZ5wfAZ22b26CRuq+b0ai9lM5sOXx
	Rf3KYk5x0RE0oJaKL+sR+0RpMPVe+UVIBhVEwB0iJSEmMLX/GyXT03eEjFs1SDpbGQXCJfF9+HF
	yNNMfO5SE+uJMy+JK8h8LpTIdO5VZMyLVVxtRJt+mxwnazcgHVrqWJBdzMMQkI0HcmEZFabStR4
	zJ55WWog83eqQHFrgwXWdKk2/aj50FJ7Tg2zvujtqCq8g8sqm/ZLipbum0ZwLfJPpBfYDJoMduh
	q1yGZlVYu8xT1TvudKgHt8ycrGF0ksHpweGNSrMD6JMZCZrOF58z5bGakMfpVLZA932llKw4=
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr3402669137.1.1796916644400;
        Thu, 10 Dec 2026 07:30:44 -0800 (PST)
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr3402616137.1.1796916643795;
        Thu, 10 Dec 2026 07:30:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm1864392a12.24.2026.12.10.07.30.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:30:42 -0800 (PST)
Message-ID: <69847c2d-4e6d-4006-ae60-bfab0db00ea8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:30:39 +0100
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
Subject: Re: [PATCH v3 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-6-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-6-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX077VWrQ3/FSG
 DNd95JpOa9JYx+vwVPdsI+wgF2pDSg42+HspIWIXTln6PDjgBIBj/po0Pev82RxdC8qzjYB3cS8
 mqO/54BHmU1xz0OIKAV1lRf2Z5rVr9XMXIEwrSJASaM/etX8pbeEghGKieunqFqHIQaoplxOsVI
 6A9qPC5USSYBAUcaif7x8nVj+iD9TThTCMwYhEztFp2Rt5OMioN+oHuemYdYli8vitdOdGjrn+2
 jgP3lKwxf77hUaAm9suKdAq49WXZWtV68yVejPg7Fd85trHTNmCCPbnBn3mh3bsXeBe+bAb5Vsa
 4JyZda2sLAO1YhzXTJ/pgnGIyHYbpBdvpxfS8cu5pofgHgoi47zydRU4GzPbEvZ3t2mBuaU0m9M
 Cic1qOhqUcQDSiK3mRa9Dx8IalE8aTz5J6ENLwwrCBRp7hiPkgSx815M4DLofVXkkM6yyPJavoZ
 COiD5NGQFH1RR7P32Iw==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ac5a5 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=RgBw9RmQAAAA:8 a=pGLkceISAAAA:8 a=LiVT62xij_yGLQ39Dc4A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: EuPPAPoxC3Mm3yET2SzIippobF5HBMxJ
X-Proofpoint-GUID: EuPPAPoxC3Mm3yET2SzIippobF5HBMxJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX8COr1Zu0YB+0
 5dLiSLRBXVRMmrYnNRQjj9m8zRxpAbu9R9tcoPsQM6BbXbNbP48prC8Zfxpo+aO09VPWXngTKLs
 eGNnH4aGr6vbPJi+AK4l9SpBsUgp6xo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Add SC7180 CDSP peripheral authentication service. It is fully
> compatible with the one found in SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> +					compute-cb@1 {
> +						compatible = "qcom,fastrpc-compute-cb";
> +						reg = <1>;
> +						iommus = <&apps_smmu 0x1401 0x20>;

It resolves to the same thing, but please make the values | 0x20
(so e.g. 0x1421) and keep the 0x20 mask, so it matches the docs
exactly

And please move the node to make it sorted by unit address

Konrad
