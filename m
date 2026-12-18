Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582567;
	b=aidOzxGj+NBYoTmmuRU64QU3HvfTHJUFQ+kwopeDtL428UpgPOegLzC/37uBFDtZhQ2D
	 ktD7I2StwmzqEy3Ha+JHOiO1avG7CK4Mq05sLbEkt85TbqBCM4IP4C667Op685vpEnqoW
	 42by1XrYp1sqc+TYSNzxW0SK7e1bgophSx6ZP3KRuDhJqQ+/pDJBqfYIVgTyIESgPjkZH
	 p3jWKiwn8RwP4Kwuq9JuXNPxkXpGlw/68Euwo28SQ+3ZRj24WGFT8nE+IyVl9Cdw0APQN
	 yScrisCa7rG4fsJICz9IYR+v51y6x3SmjYIp3GSCJjmEy0TAgrtg+TklKFKU0KtKsqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582567;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
	b=Fxk0xD5QJjm1HiBhNJx6vn0wk2Qz5G20MzY/MLUnTCsnR9opsVPmNECeIY8vvAmstzOf
	 eSFLWmQfQkkzZSNh0n80HChx7IyhNJSvIPgwoAe/iJhhhoJ67n9tdkSIGykjfumDAJYIJ
	 Aj42asHM3TN7gy48D/K7m5t+GqZ9hiRUrftMF+6IRNfWpCYr/MQFXWhQVRVE2RIpQGEXT
	 x0ZRA/H8sICuCBz8TeWmy/TzBm3EdmaKDJk7UHWRZk4DzebIhoTfjNtSJZ69Bh52e4Le8
	 4fHb3/n8MGiRpc63Iox+1Mm9MK7jJil1KLUjZ0liNzG51rPMP0Q8uiSZGXylr1duvHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjKC7cPL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pk46/Cv3";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44467606A683
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44467606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mjKC7cPL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pk46/Cv3
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PvWa1844573
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:29:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6sKC3o5YN0n7LokdpqX+Pmgk
	KHDlA/EVfMCDAySO32Y=; b=mjKC7cPLm+6jQy129Ewf+9beiRbzmN2qM4l4wQGC
	T4wVTVRi/2rdj51aNam096dy9O60IJ0YiYjyPnHtxRzmP87aW2qHkppvEmoO/Rb/
	68fQxiV/mVY8zYbfvxKr5kbiJDQ6G1ZYp+eLZQ9BDch7iberpbzUny8WlqV6QaUz
	Y7NXG1ZUkPBRw4kQA0ZKHjFiVoI1k1WzSxnXo2iI6V5M9Ade+KWT2sRryYZ4FWOt
	KpLGvLyFUpfEamW0+y+vY3+zm18WijE1hEPiVIu0Zly+r4t/w2cj8whOdd27Fhcp
	GC/eNVNpPBqoZ2AfoJ36evnPATy1PfCJgwxf7t537WhWpA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0h2r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:29:26 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so494021985a.1
        for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 00:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582566; x=1798187366; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
        b=Pk46/Cv3DtVxKYDBWMqVnGmRW3+MsAaJ7crZrXXCiC9n4bf9GdCKzkxio70iOdftrR
         8LLlekiQXseoBET4L62AmDg8FppD4npYoXBmWaN6ddUv58NEanPE0DKSkcJndP/slo1a
         bXDyl+3/kmVRhOTxmRKBbhwI/+TH9AbFIJ7nMg2nTh6rhw1nh9dZ1rkIX1qf8h/aCKHz
         +nHJc9brEOhRB6zUaCw1pt3YwsadfNE58FRkurq+BugBmunIHG0FkVF3uqBfn0E4tUBb
         Vqk0Q8qyOSnX8djFpEKuvLVvR0HC9oDUQdSO5diPd/hZJB6L83qFghuTWvbq+u0+t8fa
         LYiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582566; x=1798187366;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6sKC3o5YN0n7LokdpqX+PmgkKHDlA/EVfMCDAySO32Y=;
        b=2glzFZnLZrMQoabxIjb72iR9U3bp9lHUnMnyBw5nm7oJmBgWu5DQdOXYbgJAYY+zQP
         rhmZh8P+pAIQZovuQu1szZKuTNcimkHZVfyWac8mw5BLAWEvQhYBFlJDBpKeO2jQW5pC
         pWoyoI750YiY1LtJYXnnv5dvd7ZYZAHlU0gHoFi5GX8ffg98Ve9ygJcBCURm5mjI6aJw
         qjsgv9rSepcw47dbg/jSw/JOJB/iom6mrCpVZ79OpJ5/WFpkxbweob1V2nWgLbwE5A0p
         ZU/NfZ030UZj8bkpQDeeVLUw+xV3RyiOOshZTgeSzHAePXRRUwWxzp9CUg7XOKiIjTKD
         bw+w==
X-Forwarded-Encrypted: i=1; AL+hErHj3LDCWzCKu/sKbFDyUBPoC4Ybb/T1WWcZTUvMvyRnyDOKUGz3KEs5CiVOpWdcHogKH/cgpWxErt8XdJSYvAnP@vger.kernel.org
X-Gm-Message-State: AB4q+uFuFo0vMP/hRXVzd5Yik1ia5ZwbjM7JUqTTwea/D34sM3q8g/9e
	f8iUlNXO8OZXnOl8epPoptZwuyXhy5RKAyBxE5umDLYwlZWOiV7QopBnkHsXc2mXTUpdw47N798
	4LPbThebk/iXo2X8SbzkMSgLe9zd1pE7Nx4Vo9v8KNuPScjIRYOQYZIYHZ0ymM1f239VzSLZf
X-Gm-Gg: AZFdTZcKNFbLiNelSfX7/7jm3j7G7OV3/Nw3eTJxCGXD1vzUsVRvQJZ7f7DLSsHrqf7
	jKd5HriDqoQCi/VBIcap/IgGq6XWo0S4ZtH7KaQ5UpMj2iWKkrImVZU5M0q+jjpb9HIb0KOiCaK
	/t1+ebMGuFzPa4TxnEh0znvAhKvNf5ooqYOnhar506eQwx8ZrUnPGnq8pehJcl9YpaVIU6Q2CdZ
	aTg5vJIpXhaFkUMd6lqipm+boqYR1jmY0QNLZO+j3ABFHvinWPfO0XlN8hvIgtBTkSVeHQCcMhO
	FnpNOqleeqXyApIomZO9ffaIZfxiJeF09wkXa0MbWik5haGjd1ulVxHieI9kvngz04NTKpKSaY9
	s/MvyWojj2JJ9NYbvYO5h4iYWTnlD3GsI8Yjbyxpc+xH9zAPvInRjJft4GbYZ2tHURj7WoSj21q
	Q=
X-Received: by 2002:a05:620a:4495:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94f124d7b25mr929325385a.31.1797582565532;
        Fri, 18 Dec 2026 00:29:25 -0800 (PST)
X-Received: by 2002:a05:620a:4495:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94f124d7b25mr929320285a.31.1797582564896;
        Fri, 18 Dec 2026 00:29:24 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm18322050f8f.33.2026.12.18.00.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:29:24 -0800 (PST)
Date: Fri, 18 Dec 2026 10:29:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI
 fastrpc compute banks
Message-ID: <5bdvvpzuydclpre7uc3tz7cxygsbpwqpdrxlhtgusdlodvuaxd@u5fwp3pzxevu>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
X-Proofpoint-GUID: 5HiYPhWvePuAhXsbqEDROguw5kAjEH9V
X-Proofpoint-ORIG-GUID: 5HiYPhWvePuAhXsbqEDROguw5kAjEH9V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX9lnysVfQNXKZ
 nArCjTQjTtLG/bVktO5JoBCRtTtTCNK56dpb7l+Edy9dYWHmoqGWS4PciEolKr0khtlwdoKYDic
 nMRBSYBL9eF1Azvbt5suKVgZKHMrPOI7pZJFK4Qdqmux5B8KCKOMEb0okotQKH3tIB8x2RvUwIZ
 hTEzBxHpfUWr1WthzGW/hQ9VfJbwh3SRPMmxZgOXXq9sUiofKesLf2g3toTtdLJpCRU5F3WYPY/
 9QvHedTFRYpUzWdCaB4LR3RJ0bGUnqSSnW9Xz3r370YkNsBqy98wBvJwl5QBk+fql27kyfgFdm1
 qXRhN2M0B2sPhPavI38pgfKw1b4PGLAWdMUgzgs+ez9vmwDVwRLfYWZVQGlmn5KCJyo6dZM7034
 HTDIwUnqXSZDjsv94jODgSHaj3nUa8I4N7tZwzQIbSuYgGRlGjdrS4tNq0CRjHnMiWqOCqZanfS
 U7lbrrRQ2BqOVqFJjgQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX69D9DUtvLur2
 Un5L2RzqtKstUOB3U3086GxKbctpYKuiwc3lxaIPA8W23MgqNcdOqNqfs95v7xnU5nn5skG4M8Z
 QTRlNh0OnOmm5CZMOgXCoQbnW46sWmA=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24eee6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=iBGRMNwyvt7ilxkz2F0A:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

On 26-12-17 21:45:30, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> The fastrpc driver uses the reserved pool only for session 0, so drop
> it together with the VMIDs it was shared with, instead of handing 16 MiB
> to the remote VMs for nothing.
> 
> This depends on the SMMU driver offsetting the SLPI stream IOVAs.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
