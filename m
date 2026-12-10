Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916285;
	b=hymXLFh/a//sGWxXbne/ytvQqIvBS/sQhgRZgq7cGhLV8oY8N9lKCPDXpMzZaQLJ+J8U
	 pUuMC++TCIrQHUiH6uxnlmqzeDPAtiQobGwp6gkj7N15SXKPQq4mGor22S0oIGpdm+29u
	 fJjUOur7Og9TmamEqDvloUjIdBFP1SiQNDk1gS044NEldGlLdp55Zq2eNKT26SUHL+Rs+
	 OpyuyGn24xMaXjSt38sPlbYabEnVwXxQRgrYlFkMQVmKiLNxbybVV40Bz6HL2N6Z/33pp
	 ylCjyuv9WNseOU3gsG5cydKDatlkxoailbUPLOnfz8ohdC4AtZ4dB8ykOZ7WibzJQMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=;
	b=GyzFJ4vPRGYH7M3U63xNFJS2xsflvIynICKjpITENKns6YIH93q4arFE01Q2SZOnVTSi
	 cYTba6GRH/MGGwxHHf8KM1dIib/y9gZe4MgaMEnLlqz4TEKBN6pVJ9iVZhZIM+VUSGctI
	 cOyvTeqrEtpfjPNlvtKr/KSiwmIc6hAVCxvUqAlQ7nInxSB9a1ThTBoM2u4Q4Rs+/NOPh
	 vS1JrI9foCHMig1Eur7XDN9o6chYCAv1O7e5qeWhVygyzifcEHTYhOBJaYLXRqJszYdO7
	 rF+TfeUfqgzNuVSptC/2VwrF+QAsg0T5Le4sFN9QKO2aA9qGKZvKOy22Rn4GZcTWtZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFRDFxw5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=URgEkE32;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF401606A32D
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF401606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lFRDFxw5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=URgEkE32
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvfX71930848
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:24:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=; b=lFRDFxw55UMBJd82
	c2/lj/+j+3NpSYLjdYllrnbHyICSiWW7AxgtNuldN4Eqx7u0plGiyqP78yPMx0IH
	9nz5Vu3xbR6dOtjUY2pZGH3GaZp//gCxTxM31dkV7hzpayihCxdRkmWD0wEnyHm5
	RA7yU9GFfPheeSw6NNAy5aSsf6haFwV+wZke8qNc2v4rM/UB5mX4iMiIhRcTbNo2
	lXOci/h+/StHrlpg4y5pnTWoMXX50VssKKrTjHxScuzCxk2xvOOy2fJwMjWc1rhl
	OTD3KzcbSus+eDDDd0AXPPOQwqB2CGAtg9RDDkIGaIt6dJLnIMxLq3LYiWYy/Fx2
	EtbJGw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa384b6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 15:24:43 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c4997063aso4171141cf.2
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 07:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916283; x=1797521083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=;
        b=URgEkE32G2qzJUHNChSvGt8t6DJdeiWxG+O/ggSW/mNRFie4GJ5cPkA/gmW/i5e5/U
         mzLFz+ACwTfc8LsWNo2+PzgGQVT+WSB6fVMXySlZ7WHkyFwxywjVK4rg2/wNJ9y7P1EX
         uiFaY2lNsNbem37XXidzRlrF+LnRrLuNvLzyrk3T9eJSWfi+5CeFEDq2KZBuVsT98KWT
         FPefYIneC2mTpYrhNDCZPZj0pZF3jXLsRfiax0W83g4H0VmuxB18l/0QgJGk2sY4wY1Z
         PBvAQSisZArNSp8Y7X8fphQpcvi2B8DkKRn+44YsbelJCyeps5q4x3hHpoOs0oaRw8+3
         EaPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916283; x=1797521083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Mr/9mzmxbzgAmLlIMMRIEuUOxLiGo+afN04CgRFUAA=;
        b=24/g5cvRIEVli6zXEvETou9yuzgaxqN9/o1AK19mL1Lhu/M1rIDD5LhbCf5e2vokoS
         U8t/t54QqzuL7jlPevY3tsatXqsAmio38bLqel4QW4LeLL1KqcUFcabQzBWuEuID374K
         MPqrmAH7J9qtinnM8yL93Yy9+Mpd1tRwtjS+jF3Pfwf9MlTgXIIcfpmSz+o7k9GQmY90
         BYGla2cFnnb98kHR+TdQWjjq9kC32oj+L/axnc9tdub3Yp4PAQGcOFhGly2+t/AiEue+
         /q+j+kxbASIdiC5DsS5ZPmyfNQpKFs9XrTB72EBr+VIR1+hdZbequUMz0y97m2i5uaeA
         0JvQ==
X-Forwarded-Encrypted: i=1; AL+hErHRs+H0UVFcCchAE+X7tis2dawDrgZF9TVpNBKmGDE+blbmksdSa5FcyVvm/eSNJqJS7Aj2LKdfIisNHvg4cHSA@vger.kernel.org
X-Gm-Message-State: APuU4Z8nmfAPOyNgUVojTjnm2Y73Pb4bInW3b+gCbENHPYV57hwh0egt
	/wqlAiSb1To6HmKTZoP299a/LtfE14j9HaNRmHX9X7/MgDV6hawqO5vCkG6wYegbce4qQZi0YYD
	HHh1QPHrwqxdzJlma7OES3/ICvSZAmwxyzKZra0GxZj0kPsMGcYFYD3mWwgbSVnaCWWJj696y
X-Gm-Gg: AZFdTZd/D5TXXTs8dJHGtHoc2+lbc69PXMWcgz14FQIWIl59utsaJHfiQhL9XfdmO4/
	eQlszfxCCFx0X+A39DqwUjfCIYWMvbcDjWpJCbTqV0X9mubEVuIaKl9uyErOGsweDduKRAQvwt5
	ZIEX5jK8vj1e7FcpW+L6pBmu63zXwh3F+92gb1eNaYEFYw7u0SpxoTshHg+YMY8lQQiEsO1BSOd
	PYDFflVWpxFvxWtjhyLvSSKY4lhGqut1LfpPHszQwr6roktI4rSPBXJc5mKcFVnRROX5HbGJph8
	Q8nm+Aaa8KrGMW5SrjkmvdLLLSWXsCS2DiM442b/TEBVgdDwt9cgbEklGgSxH42EPCF1pZoT59q
	fJXo/94xCCDmiuey3DTgD86Gpz2dpG+gXh04Q2sRRvLCEebfx/Tk/4uojR/atroUiaSHcxM4=
X-Received: by 2002:ac8:66cc:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e852dc427mr79362751cf.5.1796916282869;
        Thu, 10 Dec 2026 07:24:42 -0800 (PST)
X-Received: by 2002:ac8:66cc:0:b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55e852dc427mr79362461cf.5.1796916282380;
        Thu, 10 Dec 2026 07:24:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597984cbfsm204983766b.1.2026.12.10.07.24.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:24:41 -0800 (PST)
Message-ID: <18909118-1843-445c-946b-b510e94320eb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:24:39 +0100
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
Subject: Re: [PATCH v3 1/7] arm64: dts: qcom: sc7180: set GSI loader
 explicitly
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
 <20261210-sm7125-samsung-remoteprocs-v3-1-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-1-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX3vkaSEyYxQi3
 l8F5/lakdwX3UKPleYHLMzbCTom7KQWPHT74hxTMTLZ99OWZzsUXZewlQMtM00f8V94OI4XKnia
 n+SBuQ3NvrOJGgYzqmxSlmbtvIcu4voj59txduCKRUGKnLVD03PuHdytRrLhmxP2PAOuFEmtcoF
 ffl4z12PFFH8t6MBuNg8T8t/+PQrGTpRFkftmL0nBAstLWUSZP286Jvlu3to0Boy6JkBG1BW5Sh
 9Tt5mpQA6q95UOYNB5HqdVvyOnqE11kLWm8soPw4SB3SIbqkiXSZZe1ogqLQTxq4h9vfuNNJGIL
 KBAPOf9gbeh62sa4GVM/BYMGet492Nj7CxFhBoTFOCcGKpwThzjqwQgQswjEh8DeGOYtATyK3M9
 fWxm3eKAIniFx+s/qoODdoSbXGJ1V7G1l9vC/DoAaZBGxPJzPA92D5BWzwh/WZ2TD/F8L3doD6d
 3k6sQbFZGhqryKa3A6w==
X-Proofpoint-ORIG-GUID: xBCVBHS13UQPwLXsPMrm1v1SFnpRKO2Y
X-Proofpoint-GUID: xBCVBHS13UQPwLXsPMrm1v1SFnpRKO2Y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX0v1gxGil0+Lc
 3XWp/YbkPbxIyFXbv9vMAkT28W0iZE0hFRY3XhDK5Efn8NsC+IwBwvbGvYc+Fn3Xuqp7LWmBclx
 pabNUDBd4Jdx/2RoeXF58gfnCKgt64A=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1ac43b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=SYtM5f66DbuRs4mlsX4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> Set GSI loading method explicitly in SC7180 as per the modern binding
> and set the memory region for IPA. Unset the memory region in SKUs where
> IPA is not used.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
