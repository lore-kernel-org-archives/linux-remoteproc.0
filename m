Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588382;
	b=HXqxNXUm8AO/WirGOqYYeRIODkIwek5Ng6wjZMBtWMtjxcfMT5wvVm9w+5v0EO/RkfDi
	 fb0k3KuggkJ3KH6n23VS9kOP3UqFwGtsJ+D8lr30QytLEBxQW8vIWx0hXDdznoM8cHLuY
	 +b69kvrFfDwvsaI18mR3pq87SvdSZOWqRUnv/zwf+B0siVv7kCdNvNCCVUP+6CcRou43f
	 qmKKGuvq1N8wFJRAqr8td2TiSD3jlMPnQO/anVXtH9VpqfyQbiONBl30XCuhoanQDqYBf
	 b9XkyA3fTP1ixI09LEUek4d+TKUDeT0omzCd3veucfLa+eKyilRKbyXgt9rv4QOv4Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
	b=4xmdu4NqEo8maQGUTWAv235xf8aTI9V8pgR2QVAKgSsB7mk2AmyEkYuXDhNeJ4BxjQzw
	 9g1HRKXKTw1JvUa1RiN8kXlmvRjQ07GdxvSrKGDxG6esila1eYQWnx01uG/giEs/aBJpt
	 6CCErn1LcC9b/oEcRm/qsmPUpfIKHpm65N7kuJRdSslRfnw6l3af3xB5uwRdFhyb9xJnI
	 pjaI+iE8Iipe0Kf5YyiZnV84mnBoLeWI2o1swkyt49nm/QniVdidxEI/hupZiEuz6uxSy
	 fvLERxnrZ+VQX6W0oj6/PTbipW+hS/3CCFJQiY33hMbYWyDoms33pTLOzPAUskBuvAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gk1zfOxg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W/0E0rQg";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E20606A333
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 10:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E20606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gk1zfOxg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W/0E0rQg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PvtE1844573
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 10:06:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=; b=Gk1zfOxgAPj9cRBO
	OfW2R5mIOhQDTxkEH/13rxVAfCZlZKtLPDUeIGc7nUerCeSkSPypqggJqqYTLTFf
	Bru/rLnFFIatkf6yi+Z1tXsbY0x1B1P+yUepOJfVC1n5z5EHYwTTAH9WwNyvPVbx
	q7Hi+o+F/UYmakUIKABinYzVyIACGSow+S9GLA3/x0RTwgiGSwuvdT7oO0qp1KNR
	XYLzVvQ5CBrVe+AT771scYR9yZIXQ4rvGh7vCobhtk1uTLUmVdpc5WaF45MKWUvP
	NG2b5zUOrcMlTFEagwspKPn3HIgIAQjwNSbbh0+iyLA7K+6K7PJPxdePRmIK5WMK
	dOzC/Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0wxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 10:06:21 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94ca150e6f0so46447385a.1
        for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 02:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588380; x=1798193180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
        b=W/0E0rQg2m96aQOy28JqU9Rs2BWk6ZIUmTxgsYTS/UyVfcOo8katN3ijv9+I9/ZGF+
         AmMJ95J5OQvLUaPr6id7JpGftWXTuPzTLV8Y03Bvy6XfYjDgEm2xaFgXEyHRBYMbn+D+
         YTegC4jTuOyZh9ReRqtBvsPnDrk1v/ywU54aILeiS08vfXdsyylI3z8JMovA3OLODLde
         muylGMeFVZEY3NpMnpuh/vMrpaoMDv5H3dJfB1SibOh7bRvVdkxlqjdag4sHOeqIiC9K
         CLWyH8VVg6qyUkk82A2+saGxP20MbuICg46XzfiKLJxpavwveon35ntuu/eJpLvixXf8
         9Z4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588380; x=1798193180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
        b=Hnu6wBlDIz48XoUwvHzfYYo9nV5dUMYogp4YUsQWjPp7uaHDgeZGd045cTPV6K2s08
         WlP5vlHv1bsyF2UW7kY8pvOoIM41S/8ZDgjwjz6ON8p9Sw8hvs7G/fMJo29Tr1MvJUqg
         11x+WKaUrF5bcijjkXoyt97Eohdd6G3RYNgdDQH/QFsKNQS4imgLDJgQT65qghKW4DTn
         0nkJTYwv3GSpC4bdYA7zZIXrS+Z9P0WrBS4dJNg9nCfopAlIqC7eowBaaQt8QEQCNtKj
         aObIjsz8Ww9UU/mID8jszM6lX4M9saslmIDFJt8gXO2ayFS4ihmW+QvYVPTtGoEWV3rI
         oNXg==
X-Forwarded-Encrypted: i=1; AL+hErFqCytItmTLrtZVZWdNsDIq8h4aGz/8aHCTBvlgm4CObS4Xhc7xuAyTaacfoGx4JSv9+FjjhR8bJQwpqP7HRy4W@vger.kernel.org
X-Gm-Message-State: AB4q+uGlJBPh7L9oypyPd4HOLWBRFdpwqZc8DDDdUO0YQ1E+zMrfmXyE
	M6yEC54cQLRDR8NuWbhW8YvseYRIlke2me2XAe9ddvhG8ONI0mwrSot/gjoP++Y118ePWdNMQGF
	HiQZq5Tm7/xYWI2dipk55mZtpgRtTOkkTa+N6RhJeV298JNJegRK+XKYPGogK7mcytixUIqbG
X-Gm-Gg: AZFdTZfZgEPlet1efx37MnZKmOL+Z2RbERSkBxcc5P4QjNykKsBuiE6C8MmMIICV5GL
	AUvEEwxnJKQJaG5RwppH/XH1ZfSyGSOj7BvpF/9tpb9s0d4PKfba7F1yH1qKOOtz7CQrKsVMH/c
	hLUAroIYVvnoTMIyPYJnvButdjLsI0bIl7bPH2M0RmxDv8ZPySv9QXXZKsX8mNK4WpJctY6ZZgu
	iD1s1gWHTsGebcKsZL+lwXzRbTAxRu9zSIR/cBfvyIgeiRlP8Ya2yiP7VM+jGiyPXdt9OGmTl5C
	hgmNElwEoTq1e6obwgx7KCkOyXL58rV5UVj+IdWgxfShqr919GoEkqonwv4yWIzsJ7QxGrk2xTp
	yo8k1oRK9dr4KwDMnc3tvcDewGJ1GFBeft2po3efzdVjkANDJi8wNQUyr0uLAdPOot9PF/uZpku
	HF5cFZUA==
X-Received: by 2002:a05:620a:a196:10b0:94e:6396:45 with SMTP id af79cd13be357-94f12f8619cmr781556685a.5.1797588379757;
        Fri, 18 Dec 2026 02:06:19 -0800 (PST)
X-Received: by 2002:a05:620a:a196:10b0:94e:6396:45 with SMTP id af79cd13be357-94f12f8619cmr781553085a.5.1797588379266;
        Fri, 18 Dec 2026 02:06:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4d93sm251622666b.48.2026.12.18.02.06.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:06:18 -0800 (PST)
Message-ID: <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:06:15 +0100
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
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: WDxQF2NVQfWip21j88gOXBqF5Haj4aaL
X-Proofpoint-ORIG-GUID: WDxQF2NVQfWip21j88gOXBqF5Haj4aaL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX2cSMwwvmTR73
 iAVsfl+9nRMwxkCKedczznD/MoUDxXfBe9kPhJ6EEZjQPjY/AfV8FcDZZmaka9w2jJg9yIa6QwQ
 bcz/vlEDUEpiU2tjcFH8Qyiuyx1kFCekavYj0RH8ANQVQo1ssjjbnWfEi98MTc9b8EzwGtZ+OUl
 Cd+O55huz3lWMDofhqOkfIsnQjE3/Wvje1ePF7lBetgLeBiLcD9UvP30RmHzrUnAwdwkSDJbFu8
 v8TpqibsaWGJ+ta/t1gvk5nIxxiMIj+Z98e79+2iXV45w5wbnvWiz0EIAt4FkDGsnUbxWcyZjZc
 K+AE4AsC1AqmvsQjldZCOr9ivPmEHq2CE29OWK7wf6WyQdNGo2NnSNmxyIeV09i8w8DGEVvS9Hq
 gALBkJejXeD4vptMSHemNuuzxJGTUpoHs4Ellav7EBEf+Day3abNvQibwVfyuk2mmhKF7JOQt4a
 MO4akLnN0kV8Qwh9cLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX8aO6Vjd87n1C
 cJauWIjYXg+ozwXCq6DdABF020Rktg6JC1hV7Ejl6mQ2SxwScUjkM5J5Byzz3CWNCBg/702zQue
 8NJvyFbs+ZH87FWremHdsRIanhzdprQ=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25059d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=V3JOME3gzvYMhgVGtCQA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> is relocatable and the Windows packages only ask for a 20 MiB region
> with 1 MiB alignment, so place it in the free space after the GPU
> region.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> index 2311c5fb44e4..d6c09e351d4a 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> +++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> @@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
>  			no-map;
>  		};
>  
> +		slpi_mem: slpi-region@98c00000 {
> +			reg = <0x0 0x98c00000 0x0 0x1400000>;

The reference memory map suggests base=0x9730_0000 size=20MiB

But since you say it's relocatable, can we just make it dynamically
allocated?

Konrad
