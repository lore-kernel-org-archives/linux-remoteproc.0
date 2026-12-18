Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588276;
	b=pKwWzgDi5kxqgrxBX8iolV+NOMZxrVeGDgHZVlsaR3ILU8YgFrMrnsdvn6h8G5UJTXaT
	 KtExXLOUZWEyEg+mitDtp/nmMoEgojhzSARAmgKuXJFbBR9UCoYm3lSY8/grC4jsIx8r0
	 EYnqPoEE5FEGLsXeYxh+vIOXHutBwS9/BS0S1AIQQFRpw6n19UCja0tIhVicwbu+lbdjU
	 BobKD3Rcs6/Z7dBpNdpwybRPOlDHdHGCr9s72S1r1Yx3JmnQNlXOYXGD/85GrgN6UnTRX
	 NxnsMeoMKr/3YdUapHHRKbyGgvjmKLvktNKysA/yQCwfqxclTJKeXupZw2mDC+35lFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
	b=284y2qxWyqtPhVKWnx7vDDw/xRjV193y4LRHcEjxbjKc06UWK0a6p0CZlFbS5w/uraZB
	 ZxibxnuComNeRY/+goansuzbgwvxYyMQflw3A5FYmAqYSlQ4EFyqO4XnEoQZdzcTeVC6m
	 mLkQW2Y7b7Tgzu9WVA1x3JxDk+kxhfnyRi1jLHLi3yoTskyTeiAV1XsFn6lNEJgjO4Qj4
	 sPGF22y7y6FbroITNNA/pr8jL/4x9qBrdMGa736WTf3FsMj8dNKUaQ/VoPgucTco/Dt/4
	 +OGtWjJD78EfodkA5D7x6cyJ41TAB8Y7v8r+bOdbLHGE1bgTPRbIbrIdgwFYtY1QmIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVzlS0d5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FL13hobK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A615606A32E
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 10:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A615606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVzlS0d5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FL13hobK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QFS03126538
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 10:04:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=; b=kVzlS0d5xpkHeZ/R
	iwTbLTcc+aQtopR8P5RgNVjTUW9edBPpsBHy9ulxq0+0hQ8N7RBZQXsygA49LJHi
	ePbnqqDOtks1ESOKLzTIcNES9Mz7B7FMwuVfoXa02KbqZVFWeltTjB+h8Hv35x1x
	DL97JZrF82qwLKUmSSBpsHLSc6EyRxVlOus58m6+gc2onQdo/9M3m/z7Q+IvVv2g
	CGSgVQ6GNSUj3agrzdJ0yJssPThREKrbphSSVU/LunW/b1R1EBJClcdNXMIEyzhV
	5gV5KbQo6XCiPft33O4R+XFvOpliru9mk0sty1OPlheYaR6PcTnC3WaIcJoUbBKK
	h7CJOQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8va0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 10:04:35 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc507006bso3653161cf.1
        for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 02:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588274; x=1798193074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
        b=FL13hobKiP6GAmoLuhaKYp9Q4YuaZWR9dZTpHFeb+pZ6w98aUr0zUAUYVkVQcNnWx6
         2hBMULlBAQ/jeGH8yeRt8VSQxBI9dpmJSWCPRlV966N67KsZPgHiWWY6zuXQAJnF/S0a
         vUHp1oG6mAUxLGz6OweOZL1ibp4p67YSgIGVGBt7Wni0q6Ki0JCfazbWVKfM1EczYTur
         trgzUnI3dLPDunfDZuMD3oiROYwGBGDN9z6IzaRvXlCZJpCImw31dbUd1MjzfSZs+8WU
         cP/iFw3Izfy0J6n/k1YSAFAQjMx/Db9X5dGBpLccUdCTQzUijkwDT622W4Gl77NRBYQA
         kEPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588274; x=1798193074;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
        b=J+ZTDQp/QI//wHxckmMPtWxATo1aaUQc5Ulp7KOltTQYqYk9yXhPlz8nPNjRiAPN4G
         nGQQc6NKnX+qOsoJj5Sq6itXz4W8YyFBqZ034h3KlzizKgOf5fEfB05A3fIyjN29ywwM
         FsaI2aoDP8q3uV6rvHOs/ABmdKd//CPhsTMAXxJ6Ao09Ut+uljm3hRkWqryQRkH5gZY/
         skajuV3Q6p41GuJC3F5q/QA2dmpTrAFCUtHXLBSJx0/kp/6emom+jG415Ser3T0A5Lb6
         SJ4NG13xPZ/4kelHCSETkkWOGfeqnWsYL9bFKHFB5kuM6UdvDTMMaaEc3ap+gSRjQnMd
         6diQ==
X-Forwarded-Encrypted: i=1; AL+hErG25PWfVFAVXMcAN+p/12omwCw1OG21uA51Y9mzo8SuUgzi0x3YMokTZ/O46W0Pslji3pFCOduhCn+FbDFyQWJe@vger.kernel.org
X-Gm-Message-State: AB4q+uExEtSpH5b3Q3JYb0JrN3qf0p9d3Gfa88AdD22yvcsjOs0ljy7+
	c32S+wGHv8iQlZglw/fOOoCRuHRqTtgbKSnCO5TjMxEHe1oW7B6L8eSG7HjK7Z6GRHmWIX9AT4A
	W7BVdeJl0Z4ioeI/SwMExzPd5XgkCF9ugLFuQpjwlchFs1oHfAXdVW9XFUNL5wQmebwC1xnMT
X-Gm-Gg: AZFdTZehvebHlbxn6j/dkTIPUlBuoI+lI6VETnsOzefasfUfAsj0vzT3HcHn/bU1N1H
	gBL2yVd7X6N2j3MCqMSRDMGspScBY8lSURffppm1k1ZRQE4sxTlDQUg8UqcoLuehXw2csF6XXGJ
	6tWbTAyJ0uArrCHcB+q88BKHoR7DxV9Y3wLGLgJXKQvxW5mSkl85A32b5enzp9LTjkgoP+EWZeK
	C8E0CQ37w5GiZSpOxCLC83oSKsEaFewLKniY8eMmVS4CJHLi68LJy37G1vhblqLOb8QH5s/q8ZB
	uFitrzzhiqR+C+7tNqhINhEvc1oDHQX8wDM8QeAsmtToCpzlVAAeFu9JtlI/Et5mZ3cpvjInHH5
	ya3lERSH/sl9rEaz7YPbbmjzRXaqR2vvDMub3QXZEegYGf5XZLJSdsr02HTxxfmQt4J8mS4lzR+
	fQ7Xg8Sg==
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr75476801cf.2.1797588274187;
        Fri, 18 Dec 2026 02:04:34 -0800 (PST)
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr75476131cf.2.1797588273546;
        Fri, 18 Dec 2026 02:04:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56ff1c7e6dsm28274566b.76.2026.12.18.02.04.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:04:32 -0800 (PST)
Message-ID: <9371d52b-7c2b-4326-8e49-33241de258c8@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:04:29 +0100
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
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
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
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9nm7WdnP2+4g
 LnV3Ab4lPe1Uw6nsFFQp9PZ9vlczTFnVCpAT0lexNro77wq6t3NA2qy4OW94yZLa7zn6Rb/lGDv
 1rx5vvcp/qk9Fjnw/PxTIoK3x611xaho/4f0BKb1/LHDQfNkrRzKfI6geLTNW/Chtdu+afhRF29
 jRZ1drt8+BQjNjNCbTv371PMDT/lMbbwpsJ4vYyj5Ur3tELtwRt58m6qplnK4kO9AVWXpG074iV
 Ge5PDlq9RqKiK0lqxbde3dHzMuancVo2aBWuZBHiwejKJEnL3JqlPwis+fVq/BqSx5kaV8hb26z
 1MDd+zG8++w/xfU6t8kTQhrFANZMszRGitxYVpMHVut6Y2+/22e+y2fwk6LJB3VZWynnOlDlTPG
 oMmplzdSbW99vCVDqzA3ycHACysgjOE/araqb2Cq09X1NNxLuNmIj2RNKOVk13yQInBOX7KMvRk
 wcMFopLwK+QUWNOP/Eg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b250533 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=rbNGVt9Aom05c9ncFicA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 02h6_LR12DnX-dLEDs4VoQ49HtxRWIk7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX7KWW7WkOE7ya
 jD8S2c9U09nCFqj/F+7OfINqhZAQ7+LjTeRg/7/QTfVcZ1ORYg/oraiUAgZz3ndpVzInaC1X7cM
 bW0NQ8so6+KtuiXBSDvM9aHxsbMXq9E=
X-Proofpoint-GUID: 02h6_LR12DnX-dLEDs4VoQ49HtxRWIk7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> which runs the sensors stack. Add its remoteproc node together with the
> SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

[...]

> +		remoteproc_slpi: remoteproc@5c00000 {
> +			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
> +			reg = <0x0 0x05c00000 0x0 0x4000>;

sz=0x4040

> +
> +			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names = "wdog", "fatal", "ready",
> +					  "handover", "stop-ack";

One a line would be best

[...]

> +				fastrpc {
> +					compatible = "qcom,fastrpc";
> +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> +					label = "sdsp";
> +					qcom,non-secure-domain;

Do we need this? Or could the driver use some adjustments?

Konrad
