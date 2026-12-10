Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916785;
	b=iCHUcxwTpC38pD+6Uho9O8QO/qQjYWGifkxbAX0uMXeAoA+6we2+4d8TaxBl3Uh8dF3i
	 pavxrc0dmtHIoNiVCCEKTh7yQ0ygGko7arvgqo9b/tZhimgi0PjuEoswcuLSyH44BIRBq
	 kdXSFgUb9FqB8W3XVimoE1WxroCTiA8v1CBMJzv1BHFHZCsW9vMZX1Pepk6HNYWSkPb5+
	 SnbCWGwwjz5kNMNlJQYwnWb88elnjsYqZX7b8uo80SsfIulAEcylxQErHtvWYB+g8z7G5
	 R9jczVB05PkMMiVIc1bjLFjBDo+YtaIB2AeZjfAUG5V/tv500U0UuPGjPxl447EjW0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=;
	b=5tQyCy2523gLNZAqcQHmhWbCrBnOVau8Z7dngFt9l3gtLqEA3A9F1fzLTeO9D8sDI00a
	 xbmNnM3PMvCJw1Nq6NPP0cIOLYenOrjsMciByJ93lZZ/s4I77BJvZjIfCMGiUEXJtWnKg
	 Q+ZTKoIvpgIkuW4PPIS4FsnMVW+zxamcQeMoKELP+3CfrEZx+7aQjx+TKjKCVpw5htHaV
	 13IsyNqW7sW6Ub7IfAQDFTVQI8cLzUTxJoK2Uwi3I1aDKW7jgIYHJlCoXCqcESz+zhrcq
	 aRTYBXIk7odSG/+EeZoQiNlwu8lVIhydVgSumCml2YUhoWaf6P4Jje8LUJLJueGIH+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YvxRi8xx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yko4NvHW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C39606A32D
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C39606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YvxRi8xx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yko4NvHW
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABiAJa4012926
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:33:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=; b=YvxRi8xxKJOpLDD6
	NAAwhQXVUQzhmL5xi4i4LXrMYtr+S4fg686BaFwYyZV+3XamjA5/xaftWSjtk2ta
	v/XD8e09+PJLgnqDsHNzyeq6OgMwTtVeXrthbPyeHTN2Cvx4T0qwCX6CmZUPuNsL
	uSoldv0sD7cm3Wspzxum42B682/pGvbzYdq3Ditz858sBf0M4MQ8gmPcI0XwyvAT
	LaWUVsjQg16k3k5OsHsqLOXzW5qPgKqvrpnRJ0sKe/YU3FZY2qQIU1QK7/bFcDMt
	7zOf27DZE53r0n5880V3Vnlulc3mArSdBV7Fj04nQQA8VBwcW341syIiI88VCDSv
	IC3A0w==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpjea4rg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:33:04 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99f15942731so48058241.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 07:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916783; x=1797521583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=;
        b=Yko4NvHWOl4ZVWfLeWqQKP1JkMr8OZyGTeH1yv9dY+efT+eOUOjRbR8xYtHAx+0/Pp
         07PSqTz6lmwEW7eZRUOhqfmtl//qVnPO7O2Za9igO21CoviWO8IyI1KEwWRvVN8eD8/6
         Q0QmeOJm3/CAS2qqIZYkJIp9DUlnsxZA6IGCMz3N4K63sVNhn8yWrd3nRQXGD7OUkkvI
         ithSlnRsqrDrxP1v8x/5u8r9OFpHQx01u+wbArj555EwdqyFFfRyZnlHa7ehkjnAczlO
         FS3023++TSmEWgDtOUZ6KIXQDwBtR+u8eHrKZdYKSXcSm1B/7cU2NYG9BGwCQWjBGQCY
         6A5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916783; x=1797521583;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVztTqNj2S9Ke5+h5Apfo9zMGsVZrC1wF6jfbqWgPHk=;
        b=bWAcPeeuDq3OI6XGV63kePM3019Dlc4kXZINzlMFcaY8JinHD3n072vRiEThZu+LMi
         jDqoIe/zUcKjvxYG4PMcbdbjEzgI9du0SAw+XBn36YcwjBk7po5K9XxR09R9ptWlENEK
         itbBuq4X+tfr0FsaW6eJhK4y1bFtbOBE/IJLUeF3VwcNN2jMA8MfIw5yZKU8he59Ew6W
         E2uAAOQQonA7TS1YzvOVaiqaIMbY0s7WoaYKuhr/cT5PAkyL9p6jnsw2Qewk4Bvp8d17
         G7yuVt7XvMaNXY0skfVMo2F4oLFIh6NFFFkOHvVwHVwsZZlonr+hcIAuoY7bJcey156h
         DHHg==
X-Forwarded-Encrypted: i=1; AL+hErFvwcbiwmCkN7VSvhkj6DRH77x+cKwvyl389XGleZIDN1SX0DSSLIms+3BnW6qNb2m93cgEpQIYPdv5ictFMetO@vger.kernel.org
X-Gm-Message-State: AB4q+uGD5dQPeKmb1S/V++V6uvU76vq1qDXnN6y3ZIcW0RxEsVCXP0oG
	MwNeAxVq/LRVZCnrr9UzFYcRn7nMi9eJHmZDQ2bVe0aP/LLUtErGyHhMtPR+NQhgwMoVzV5g1R5
	vBUImfLrTxJaAEACT4roxaystOXS0IjihHjDGb5WTvbJfvgKO8Z3DpyPb+Zmu6p319pNZRuC0
X-Gm-Gg: AZFdTZcvHL8gHI12xNgunnvvRCOt81rckp9Ols6MN8k74cP+QdY+NZ4yVvERutloS7J
	+pLQ5F9ohPkZVEX7f5dbRuLxAON6Tio+wnAeBciNjRzMdBk2fas9U7hJj4IGUKmFcs2LuL4B4qP
	gw6a8+3ImiZdKti8lGqAA6IJrsM89QlOEmadyQ/ocTUx1LZMloyhVTWs7UsKlQEy2ajt3eobV//
	ekh46/MnNp0zGcL61Kr8UqmVB8ELp5eqEjH2AGPOzMo2DiZEt2XmbcMefMCzes2/3sZkAK62Lso
	5J/PlKD6QhbYVKVVOXS7md/3r0LJH+qhiRaSEwr/vrff+7A43EV6+sez74lXzZVUP9NtufvvtfF
	3jlIDh4m4Ni+sbKxqgAir0LU2OOm+lvaWfmcz7gxsYZc040KQ8O7nwzaOlvYcjTlUSx7pLIw=
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3252774e0c.5.1796916783569;
        Thu, 10 Dec 2026 07:33:03 -0800 (PST)
X-Received: by 2002:a05:6122:2bd9:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f0566bf7fcmr3252722e0c.5.1796916783053;
        Thu, 10 Dec 2026 07:33:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8153sm200942766b.35.2026.12.10.07.33.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:02 -0800 (PST)
Message-ID: <d5b71208-4636-4d10-9c43-8876d1bc183d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:32:59 +0100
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
Subject: Re: [PATCH v3 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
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
        linux-remoteproc@vger.kernel.org
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1ac630 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=tD3WB8m0ovaZYqkO0MgA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: dxHROM7C5NcuBHLno5rqYEZm1Vbm2pKm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX6anZIaouWy1f
 iBbK/WNil0+6YO4gDDv6ypUymbT2nVppMNJ6F7vGA7Zsy53b+xMdoISeUpeeBloi0UmMNBfN4jy
 AVQeKdf4+ZxsahWIKlZoYaGSf9/mweBDAXsPXuysMRpg+Tj2GpIlP1V8Nti6F3utHYZZCdx09cJ
 5ITrhdCgYZDK1pSSX8Xh+wbvuEU0juEWbfz1INzw90bhoGT5bWSaw5DJ8DnqCz0tqdatOO9+GtF
 4dBQa7Z+ECOyunXYj6Od87o2l6rwHrzRxjxmpbICYkUF0zNufpnQ7UnqmZbSQo+2c9lzuKfHWC4
 KIE1ij0B4nbzfKhqZ59cozl//UQIqj4taQvk8olz0vLVRLmhMVHDDtcrj3cWlg6WYiuozl4OI85
 /pL2ufy3pA1gtRuRvPM1mrwlTjgMAoGzPSHBZvEQfxZdmQHbRw2NwcHWsjWhEyTWUuEn+GG9k2Q
 vX/GTjhWRiEkDHHX9qA==
X-Proofpoint-GUID: dxHROM7C5NcuBHLno5rqYEZm1Vbm2pKm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX5+f+2NnaoDsL
 hEEcwJ3nyu8kqw6/OYvAViSioIEHp/KeW5Op6tL/inAL3kP4eAc33HsevvQM0TvrJQqHGujHqTd
 1hh39wPrmoHZcUKetcT8cO+6VEYVetQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
> for Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

[...]

> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> @@ -13,6 +13,7 @@
>  #include "pm6150.dtsi"
>  #include "pm6150l.dtsi"
>  
> +/delete-node/ &cdsp_mem;

That doesn't look right given you're enabling it..

>  /delete-node/ &rmtfs_mem;
>  /delete-node/ &ipa_fw_mem;
>  /delete-node/ &tz_mem;
> @@ -585,6 +586,10 @@ &qfprom {
>  	vcc-supply = <&vreg_l11a_1p8>;
>  };
>  
> +&remoteproc_adsp {
> +	memory-region = <&adsp_mem>;
> +};
> +
>  &sdhc_2 {
>  	vmmc-supply = <&vreg_l9c_2p95>;
>  	vqmmc-supply = <&vreg_l6c_3p0>;
> diff --git a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> index b9cff60efe6f..8703dcd0021a 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
> @@ -13,6 +13,7 @@
>  #include "pm6150.dtsi"
>  #include "pm6150l.dtsi"
>  
> +/delete-node/ &cdsp_mem;

And don't worry about this, presumably this device will have CDSP
enabled soon too

Konrad
