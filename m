Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584664;
	b=iVo86D8hfoNhkTIdEhpTMT/1bo2yNIpVpeGKbN1GRd/iEi+BwFHgtY3dm/gQKLw0F4jo
	 wt6OgDPbXuYZmYSWBwumOFGJgNLSx+aQrlahFMNHBlQGmOrHy/w1sikQ2/oDzk4eVoJC1
	 fX+LWxKmI54klvRUiPFT9Wovoxmy4lsmFE5Jp28vMEiHwKFnbDbQez0ngf9qq/e3lDtkm
	 0d7QSKhBxQDTDGOb2SGhPxrxrRaJL63jyp42hFPjIddHXzTcp9KuFj5a3o7UzJbnVTpj1
	 rZLbd6JE8PdqHNWqOPaE0+jFDMnxEYqDNYNmOK5B3bbqCcPiTXlOdnKtFmH1ejvbaAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0eAlFpjTM/oVjZlSVmzg3hYGSs6S0CpI/1IWn5MwjPQ=;
	b=PvlFWsZhXFIAnYxQlaTyrE4/tZ+egVcePHPPuHv6PUtYw2cJQ5f7mlXUcVkspw/wrOwT
	 ZLIYHe95jzH5orxCaJmelLjamgO6CI19oQjqgD5GPByj3OmoWfCtI3y7mPd+trxZ+WCXR
	 2APdaskBYKDi0ROtQOzi/rtHcCgdvdbyEEgA93xZG12NmBpcwpOJMxIh+O//GEyAktl0+
	 HxlfLeslgoXl9Auvu5IEjtTEiW/RqBfWJua5hC0HBcp7L7xh5VGSQPWE1fU4YT/f2BHiV
	 qOMucfudyTiCrYlEu/3vlPfqx8KYX3J0pMZzWg7UCvdLxzXdWQIeHHG0XTy6ri/RzGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN5bI+CY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Lj/sv5H8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EF6606A32E
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 09:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7EF6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN5bI+CY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lj/sv5H8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q1hT1844679
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 09:04:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0eAlFpjTM/oVjZlSVmzg3hYGSs6S0CpI/1IWn5MwjPQ=; b=EN5bI+CYENjaH22f
	YxnoraVm66TTPTxE0Vxrn/H2SfGtiysL+yiyTPoR7gVWK04Qr0YzgIDYT5mMYNd1
	BXb9hw+nBRJLrhMK+sBcu8AUMVE9BbvHsjSrulJtPTV1wthPAcfT8WSGaOOLQnXi
	CZRqw3He61uEByl0rtjLHBuhv3/pG7uSfPst/Jn7zfy9RZ6GJqMja3bPkxkbEK0R
	u0nNzNl9hQQB+xFH0WSWdukixXQC3kpjlsQyfPkSP20pedPojIt4VazNpMmbkmvI
	Wux2+oz2p9OeTLbNCmugum4MbaRt3Yapp8plIm+3xgFP21tn/VublH6Wc//7Vt9n
	Z8do7A==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0nhd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 09:04:22 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1c573ca4fso92195e0c.2
        for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 01:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797584662; x=1798189462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0eAlFpjTM/oVjZlSVmzg3hYGSs6S0CpI/1IWn5MwjPQ=;
        b=Lj/sv5H8BEVKnTkZUtBrVFwDtoylJw7uteLEKHrnd3Z7yXt+5KUEa39ahWbE31OtWd
         Rm6A9x9yBxUBQ9kV0SHMsqz5ZKshC1BUhp//kQsXIkfHGuHiBwdaIsN7wJRlr7sbQWXY
         7R0n3EQRrMajHKtNUKqjn7IikjG4aYbmNznuy3T//w6P4OftP4h+2PIBBdGrJaBrS/27
         I1xP9KjUQu158xOufSt7IoWHijN/iJPhU1d6dFTYo2IkUo0kAAsyPUfrhYUqEYpAf6kD
         YKvHDAzvac/idRc3VTd2RjiyG0/20OSo7W9hdp5UlvOin9g8BGQNLCRhrFXmXf3zDDGY
         OEiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584662; x=1798189462;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0eAlFpjTM/oVjZlSVmzg3hYGSs6S0CpI/1IWn5MwjPQ=;
        b=QZ2YeRUoBpMTesE1+DQwGfQ9Zv4t3AZhClXVxLDvFWPxt6KinxwFzFnM1cZXQK/CWS
         /1xWFaHEmX6rDZFEw3K/yLvqG2PGISwPIi7Rg/9JPTClwG2z5/t5HtClJLIgxw43VbGK
         losiVeTGGIkMSYcgNjVW9Yy6pHEismWJvet5X2pKpO43RUOnS2xJWF/eNPOSdcy6CJqk
         6OLZazutx2HNQOjosqHQwtRgkVjtVgFelLvNqFFmzxIwVZ6KYdvtTMO7LThpFRDxZ+FP
         DhBeRZDCOwf4xQOK0jKC6Wf9iPYLOW06LUT1HCEs62EgMB+Rtcul6VzhXevT7Lm4ZTSd
         HtQA==
X-Forwarded-Encrypted: i=1; AL+hErEhElnn74GKqPJQ4HW1VGDGNFOQqrSaTo9QRr7CqXKv0Xlp6aYofUe2GH0pBQArEwFw/4vN0NPi5orYYSRUdZkJ@vger.kernel.org
X-Gm-Message-State: AB4q+uG/Mj2PMSjHF3dURIKB6XmfPmqjLpwIGFWewsYJc1aMqVhQPugu
	+zVdSH2T9W7J8+S3zW6ZedyDCxrXz21IBbmtlRlqBz5CUfeoS+g2ghZeGNp+7FwdG8WMduu/260
	e+eDrDcXSX+syZnIlXf7HSaSefg+vkDot7s9NzM3bimZKumQr0Otg7WfPJZdh7Xz18UyZVnIe
X-Gm-Gg: AZFdTZdN46v/igM7fCwu5h2AF7jC00P4db1uUaXwe0mkgokY8CVispDPS5EVzcaPvpU
	7ASWIDzbVLBvBg9RDoI9Co5RXT9m0OPWpzOfwmagRygFh7G6WMHMkP0HNYkOOGkNksaXCVX3F7z
	MDrkcN5qqIQF9dsPSi95inCNcjt4tgFDQ+zqbGGrflyV+Rbx/yOGmBH9l8pBmKQWuOKzZ7S6El1
	JSQu1J6Afw1szVhRRTg1iTFq0XIs5s+xB8WkZYigpxThYwU4tV7sofl6ODJ/Y3YV5obubiKHQ+o
	Y4tg5RK3mWWwWb9KVYc/QHV1pPGNSPXwSxAxIKfCncQTVMjOQDEvIZ3toywJlmRjQt2qSsbJaUS
	QiXUEKydHYumn7RQsRvA8nsYHGvL5dHDFTLvv/CotUlGrD/mDF6fcJM7PEZKtZjBD8D1kW9wMk3
	M6R+ejpQ==
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2723328e0c.0.1797584661820;
        Fri, 18 Dec 2026 01:04:21 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2723299e0c.0.1797584661246;
        Fri, 18 Dec 2026 01:04:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm144668666b.23.2026.12.18.01.04.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:04:19 -0800 (PST)
Message-ID: <a007ff3f-5a34-4a8d-8eb9-d5bb56af3b6c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:04:17 +0100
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
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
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
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Oxuxg18iXnfqpBSx19Ga48zkDyqtKKmb
X-Proofpoint-ORIG-GUID: Oxuxg18iXnfqpBSx19Ga48zkDyqtKKmb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX7skvMc+vg6Oe
 bkuIwOwdfQfw1iQu9kWSl2qwj5SZ+ryqaUeU77xROyOcd92WKeL7/w1PsU8DES5OmbNFSQwbpBo
 mcHgjAKk/7CpvdeU+jwVpb47wHGIT/oSPm1CbFXJGG8E7+UnydSwy5hZbzA5RBcVPiuTRbbycK1
 gmsHgOrj8QiCpVcRMOFdsdvG67qGtDxbkB9CKeKDOHMnYjNNo1IW+mmkQHX7j++M5V8tGa0Pc0x
 MQ8gU79od1kPDXXcoimuroENkbVKPVghcJJC5UdqBzFv5B7SBypn5v2gCUMlH6280QjJC0t9ExU
 Q3oKVlGgfT1Fbehaq/XSxNNEihpyoT6Gzt7awg8MPMWDa6oSC+eB8Q1iAmcA3RVEOoUfvY0qP6a
 30l/d389CC9nWcpbPkO0m8fMOBhEsKUe79FgzfC9v5wAra1mYuirxIJ6WfOXuqcyhILVbTOOEkf
 AMKn6H/U8pnggpuK6sw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX+E0S19G7Qwo+
 f98Fgl5eMPURVGec6UBxrCoH2Z+/JekuyQBBdslB0YmYoqWWfiwLOklVIcklr26K1ZF1Y6Jq5KT
 C7ztxfgecuy2Aot5LsYf0dT449AaZnU=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24f716 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=ziSroituFVS_UdLWyC0A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180035

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
> from address bits 32-33, like the other DSPs, but unlike them it doesn't
> strip those bits from the address it emits. The fastrpc driver maps the
> session buffers below 4G and hands them to the DSP with the session ID
> in bits 32 and up, so the SMMU looks them up at an address that has no
> mapping, and every access from a translated SLPI session faults.
> 
> Give the domains of those streams an IOVA offset matching the bits the
> SLPI leaves in place, and apply it whenever the page tables are used.
> The DMA API keeps allocating ordinary IOVAs, while the mappings land at
> the addresses the SLPI actually emits.
> 
> SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
> the plain SMMU-500 data.
> 
> Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko has some easy-to-fix comments

[...]

> +static u64 qcom_smmu_iova_offset(struct qcom_smmu *qsmmu, struct device *dev)

qcom_smmu_slpi_iova_offset, or something like that, maybe?


> +{
> +	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
> +	u16 sid;
> +
> +	if (!qsmmu->data->slpi_sid || !fwspec || !fwspec->num_ids)
> +		return 0;
> +
> +	sid = FIELD_GET(ARM_SMMU_SMR_ID, fwspec->ids[0]);
> +	if ((sid & ~0x3) != qsmmu->data->slpi_sid)
> +		return 0;

This may kaboom if someone wants to boot without Gunyah, the firmware
SID ends in 0.. one way to fix that would be:

if (sid > slpi_sid) && (sid & ~0x3 == slpi_sid)

but that reads like quite some spaghetti..

Konrad
