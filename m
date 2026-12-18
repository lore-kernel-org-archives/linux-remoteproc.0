Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582366;
	b=pl9jTLkeH3mjG+LleqOmJxop0Z7Bf0UB5ll8Eyx/1WnGCzUVQMw4RxfGWEJ2ShNyZ7jm
	 QRSZZYr45uo0580ezg7/Af7hrU3Q8zccqZh0tBjQcOkA3l6mHpWWZdxx+EkmxmflX3qmY
	 hEC9CDqKsQjdXCxnCLzn3cGXSk7WtRL6dGf5ID7AKREZiyER7aSfZFy4fo3tSc1XZ9wI9
	 DeeRzobyeW/cyPgv+v/L/PPC1XyeC1xKs6+Q3c95pW5SZXwfj2Hqr6WsPdnr38njZ1cbj
	 vo4lR2HmDe3ctgbPb0q0kXsmVSuORopSE2OkI6tIULfGSAxQcxrzckVRjJSyKMApf+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
	b=PHdrPWq6YyAnAtJ7FEZxt6i+gntudNbj6vfEUX2Qr6Sez8gAqLg4hkZ1q7gFVDueNHHO
	 Wc+8l0jC3TLay5k3paBu4+HStUXQ9KFNSgFZQBZOO8q9ldmYvDWUXjSgAafQ5gEZ0nsY9
	 W1hX88LUEC3KZzQqpfbXfYpTfiEEhIqisu4lAk6/cjsShPP8WQBuwgm5W3idtUTtoGJPe
	 k8Wk9sCBVwcMFGwLIB5eb7gSwlD2adO8tc1NCxpI1mD2tPqD5Osf6zV2A3DCSAagJ5zxY
	 jkAtkncc0UIEzn4yUOTP90XDZoOLN0Ko5Qu97xsyAFE6+IYfzWO6sJ3bT32J200iwbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQoYqcaL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Sl+/a9Bz";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CFD606A333
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85CFD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AQoYqcaL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sl+/a9Bz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QB0d2015670
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:26:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8U7sijvimKSZNuYE3loLXi5r
	56GmCyY3Pooeuco2u4E=; b=AQoYqcaLsiYLuS1wXSQ7Q39Gfzpe/3x2ULEJpsqh
	GzVOxBWs09OBKVlY+SGptEhFFvdIsG7qjdDVvx5sM0qit6pDD+LIvK71nMcGS2/9
	qz42v2oEZCsjM3CgdGmYcRZhiorGjdDQ0Cnga++VOVSHn2WmyL10rBjw19ZqhD38
	Wv9qZz+MXfkbl5FWFc5F1db5fZa4/31uB/skFFmJwX1XbztdX4lMAcBPEJhqoFFf
	bzYE8Nr6PahBzAwve+lmnTxVoBD/bqNhSilzoRVJbs2oaUTMbvgpnjjGsoeSo0Iw
	Qcf71BmDTJYQlQ+0wFBbspLoPOQf3B2VMd8Sl7ACRriiLA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aaqax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:26:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so365508485a.3
        for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 00:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582364; x=1798187164; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
        b=Sl+/a9BzT7K5S5IUAv5PxKSA1wB2RiWH6krOwe6bJe0xHozt5sXcCKOEGx3IzGcuoy
         nbju6t2JnKg7V/QVAyMlpiK48W1M6uYWJQp0j91owwadT/bl9lrbZHscFKK7+eJCIvSo
         L/IXrfzUgvBnS15HCJjXebXisyQZyisIn08IRpAMxeFNFJareKdFE73GDnh2sTvXLNNZ
         eRPV5PNa1RNFF1BFIPZ9SqrUjNPuPCL1fatu3wEJ/HPPTvglM17dq6YN+4BuQbKyvyT6
         7V6w9hKyQT/gQtYGk+IcuThj9Nf2A8gkQyMIevORrMdTtHOxooOYJDSVsMJmV9c8yDPr
         deNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582364; x=1798187164;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8U7sijvimKSZNuYE3loLXi5r56GmCyY3Pooeuco2u4E=;
        b=aYFSSWdsQXCwA0QH/t13sw97IuuSa0phMUB6X7tEpbqSFMstj7kscNoiUgC+Eyog2W
         D16W/IPsZp/5vGibrdtXgToMDGg6XqhF9XVKGqYVxCvD0Nm00hv6nN4bCfaCVSl3iGXU
         lyqYR+iJ1zdFZRZEGlSzPouMCSBryILTwaXVLBcfQV3d3suZghUe07iKo8sC0u0NWA8J
         vTGnpEWeF+NLkQ/twBESEhhSWq0ycgl+rZARLzfo++CFrxhjoBh/sTP5gSOWyOU2qoi3
         Orf2FIDz1n4JiKddBRdHwPmVuNnJ7jQizukCx+pSe5oE2lyKQlHW1ff5za90aQOmY9n4
         myXA==
X-Forwarded-Encrypted: i=1; AL+hErFo+/RlITSGKKVKPLPrMB22Qv+UgdXbGb6/C8g25wQ6mcN8DVqMg9uhMcsVa/61jwSxmzmhydLlyIfmwNSZv+ZG@vger.kernel.org
X-Gm-Message-State: AB4q+uFhugs8VmUaL6ryxzxmAYKMIo30/i7XE3inrt8HB8kS6ukUdt0C
	jWrTmRJnai1HcMX5vBh5S0Lpr4l+v4pwlg8xd8vx6k14sfqSq1DxXHoFoHVxaQ75g1E59Fp+ACp
	u26L25ICknr82sELRWR93QOLHtdxX5im+nPRu7wGkhAGf9Mk8tQ5YA7WROMwz1rE7FjU/olQC
X-Gm-Gg: AZFdTZcF0bxBMv4c1L0+gkWrTVe4RzCEXfg69xtR2wDlGf9o9cppTBLz4aJ+Dwk7z3y
	rlHID07TzjLocoQF1mx9yP+7EoQC+XGQvd+LZ4oNBt3FrXwAOY3HvXfWTaZ+zLjzwBRqiP4PiDu
	r0VeFK0eGldy6hQTz57CDTWN2WK28Gr0d642m9N0F7KxdciBa8/fPFcExGkUKlnRDJV6TVaAdeW
	JiThkbtOPbdG1Ok4ZfCAL78p45OJUzObeQnkCzDlg3ZkpYHvMJUDhI5jbriRRg6yXLV/JrcE6iW
	TE06cjhl1BF7T8WLMODAGTg9x18Ax6kdZ01pcUab8aLNZbtDiG2r360LjhpYXayz8SoKNz23P9E
	f81Z0rXzRStkf0u02vee1hj0Shk4ewe41nsSGVZ407XsShaUulQ7g8FtQUcmGpnjIQ0MEYkxAWD
	k=
X-Received: by 2002:a05:620a:a214:b0:949:b8b0:1b11 with SMTP id af79cd13be357-94f126ca18fmr751403885a.44.1797582363569;
        Fri, 18 Dec 2026 00:26:03 -0800 (PST)
X-Received: by 2002:a05:620a:a214:b0:949:b8b0:1b11 with SMTP id af79cd13be357-94f126ca18fmr751398985a.44.1797582362816;
        Fri, 18 Dec 2026 00:26:02 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1df6sm8976396f8f.56.2026.12.18.00.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:26:02 -0800 (PST)
Date: Fri, 18 Dec 2026 10:26:00 +0200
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
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
Message-ID: <2bheqahdj6libs43vgdbh5jiwn2hxjhbaggytceaahr7ujforx@ugvsinyphbov>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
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
In-Reply-To: <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24ee1c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ziSroituFVS_UdLWyC0A:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX+YBj038pvz7y
 hlj6+/nnkmhH19xbrXrXsl/KebX5bLWMdeLt9K2qw/wqncQ21YEML7PyxVQLvMqj/1QlcXWX3AW
 rMRwyyTzkgP6RdSlW/5YaMIyYqhLGgA=
X-Proofpoint-GUID: JcWXNmw-a4wowTaJvtuPh3C61qvWvbLO
X-Proofpoint-ORIG-GUID: JcWXNmw-a4wowTaJvtuPh3C61qvWvbLO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX6zTDRhThGDBH
 d+V+13IcJrvRCSgty+NYKd0I8Ecw7zCG+qK3ewjqRIH3dGQzEIuKJdn6vAEIFilX+Y5tQGnikov
 xeHntsFrwv2GMbw5YW81gjlY1Xm/wn7c0SMAIlHn/Mdd7mBDeHC9pxLZfDcR/fdeJp8Fn97Rfr5
 ffGblrWRWxfB9GRYcV0Mn77Tz+xcEydzAXOPDowm5TweMXns3UyF0DFlYr1MPZWYnuNeKIZbwQ2
 dQw81s8uHHX3dKS2Q0YfZjBOTAJq/Xq3ETve8iHmXzgpdxnS1DjtyJyeWlfOwDtIA4A+pADP4Zx
 86/9R8NZuRgtr1WTcmwP3fhXUOVJkYDdGGjn0g89S6fFBHpr70nrVrzuAMQ5WBpfzOBmNQO+LxP
 g9HUGfkhCVzIzj5kzxoXzrAoPn8gqAnB3yBVV29lQF7vLoVxtEyWm30EETgRePzCUUTKq8LOmGM
 oZn/X73dX90dZNyGCbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

On 26-12-17 21:45:29, Dmitry Baryshkov wrote:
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

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
