Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348392;
	b=BJXdZXX4zGgv31Dlw4Yulxeh5EEwM6pnnbzZu3l7rgI1RH2u4NQiTBs3b47M7HZ7LiDa
	 YrTd0bTkTfbriFv/M+bZT1+sg83/gOUc3gcSrMUseRExdAfcH2CvQSP6rttmVPi2u1+UA
	 KE6m3I/lvg6DbVnNNFHaMJ+cqaSxwfj4PthnqjPddS4wDp3OxzMxzWlrpDea/F7TGtnN9
	 Hgx+n4f+ZuO8ngdAhPdlwjqAR/U/Ae/xeguSDoiqGL7wC3KByFTeIVVB560CTvWthuSyy
	 M7ncoLZ5FaM7DYt2HTsqEVyxxuAfuYUTZ8S20DRZDdkxNHGGGS3tqO5ZxgyFBsDzALQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kJeJO8WQohdTCLYgU4XsnloWlnYUDC9fzMwq4Zb1kIM=;
	b=aCLmIuulunPEFAJSzw7ptbgkxtyoEWaD6Dg+HKqiXMvjNq/9lGfG/aQH2tkloh+lTIbl
	 h5jkfHeNKUd0AhThzmOjYtM8p90FAwzEVbCpz8D/sShTJh7N6U2TjwS8RpZ1TMOzQORUu
	 DVK1vBhtk0ebUoKEjtz2VkTNjWMt8bNcgX4WGfXpQjiS5vE/cfWmOMCB4XM357itrkKD3
	 s0YkEy68uFpL6ed2KRwmVBvXc7+Vs1bJVs5CxnfNngs6VDymxU6RkgxDBhIUnJSOFVlT7
	 Kyfqoe7IrVJhXSsRrrgHNYH55yTcCxN+vwWljuEl/OaPLKNindkEcGxpFTD/+FHonng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aBfWsHCZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hseDVAoA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B31B606A321
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 05:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B31B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aBfWsHCZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hseDVAoA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4Qr8P042679
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 05:13:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kJeJO8WQohdTCLYgU4XsnloW
	lnYUDC9fzMwq4Zb1kIM=; b=aBfWsHCZr9g3D9Yftl2H7UzUOCczkISa+P+SWFhG
	3rf2NFrkdKDVx6h37LPG6TuJwmMUKTWpPaNgb5przsFk8roDp8c7CPP/epFBWgc9
	dswUWhsUR4MEcFTQhpEaQ4391G9Z/b09M4vVY2K51aY56eJdm53lhuQKUzd7gyl9
	P5FVk7bU1c1a3UITit9K4SwGkUmkbJ1E4JMVfHSMoLxFiYQ6oniILR6lomzgJN2g
	zbniuFIvqcvMty8TeaYp4b6nN/Y5a+MIzoWyYu1otScBjr4oDPMAn7ukySS3YZF+
	IDFCtk36NoPPam3lhohnhXpHfPm6NafQU8gcNiwl2ppWSA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fa2gm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 05:13:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so823556885a.3
        for <linux-remoteproc@vger.kernel.org>; Sat, 26 Dec 2026 21:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348391; x=1798953191; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kJeJO8WQohdTCLYgU4XsnloWlnYUDC9fzMwq4Zb1kIM=;
        b=hseDVAoAY8uPj08lVr4xrF1QIpMVw5bjhnh3LUS5gX8oX39ckMiKAoQL6Wc9G9atX0
         OSKp/V4vOeuxPwMD8cGy/lPxjKonom4l3s4OzBIytA8pNoZ3Mg1DnMuRVvPER1d2sO98
         Fm7OlgXgPLKWv5kmciLTTr7pMOF6Xmiqoh+jQK3omUmvn7o4cr9O7N11OBHgHzSiRdTH
         30VzmdwVw8uG2DSX1R4YQbxTAadUf3CiPDFYVxASl05pEMFuPSgXUs2hz9Va6xRRZUqz
         A4gwnRbKerDlxBZjE1+ywCJN9y/fvHYtXPzTFAEDdoFI7cBzQfGGUa90ULeOEE0alZa3
         m8tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348391; x=1798953191;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJeJO8WQohdTCLYgU4XsnloWlnYUDC9fzMwq4Zb1kIM=;
        b=aPLKUHqbv1Tihl+3ZO4hXv52D91gkmwXaC+AXtYdronL1MpAE07PJGhrY7fVhwxmFm
         I+DI1LJcbB17m6e/bY0s8x5SDRaXZkYFeVFjRVsmGkB6A02BT665SkYgIs2A+GwsbWQc
         nd8CJZrrqEvioG7AlJ2qIXr5hn9KFhgHzfXesNGZrxWpU/w3q36hPasy1+n+6mJI7Tt4
         ib5kc7/9LyYLzywiMzvwFQLg2jEG9YvwYGupX5eC9jEepDi23c5/U9uhElX1ltGwA2AG
         4PV8OJeuISCGwHiNMszzeOfQU0Kd2mcQ0BNceScTN16r4VYRSfNucvqL3RLZfIz7Oaxe
         wvfw==
X-Forwarded-Encrypted: i=1; AL+hErEemF99ZevG6yxBvU7Uo1gbz7yIM3/LDoh32aZ9/MF0IVuijijqb6iLAXIfZlESKZS0lTXbvM66M8ZupAZ3xA6q@vger.kernel.org
X-Gm-Message-State: AB4q+uEVr/WcFnIG3yC6RAbJLKApecRhJbWGajwh0leFSJWfCfQcPgPD
	apx7r8UBsfBJzujPIFWm2o4RapOyyY/8cnmgDO7DuPkJfCD6HOzxu4ZZ5vnzuWW0FT0YMY79rFy
	RG1NBC7PVBV8Ddz0Ac7HNJD/mOQCg9/LHBT/7uAaC190NMOL4ynD3k9Dz6P0eHKsxjE0Zz/mK
X-Gm-Gg: AZFdTZcP2CWQPDMJTnyHjxS2RR2aJLU26UX4ciJfk08FKw89OiXVfoZWIBuosb2IIEU
	E64ZpskI6qNyPecPaAjvQ9QdXwt/cOpvom4NPZRvQdwmY9dFzOSadPYci5vM3N3tfL8/ZqodnMZ
	xITi8j4xF2VKcclrg07UeXMVbrxY1H9OEC2/IOcEaGVhWpfD117CZqV4+V9MEQyjVU9zunF3Q/P
	rvImZHBzH3oXBKEymh7kJ+BtCLMqFHewYuxQ0ZhqXbv7+bUhm98gDp0wmIkcSPxdK3ADTtv+5tT
	mrHkZrbF98ofeu8GXXIeyHAWUs2bczGAIwHYpj0sH819JPn1Pfw2k/0Duprz5NK+b/2P7WgHF17
	AfOc7umA5mOxSQ9HOuE2FV/N0+rs3NVkSsUuc6OzJj+/3EaUMhLqQrTu/VNXo7oLICSu1fKeEcb
	gY6e2sTGB2oc9sbf82Orf6nqCcd/4QqmLxOa+iyI5HjJm7103lhhGc/DsiSsKev05xEUn0mYX2
X-Received: by 2002:a05:620a:258f:b0:949:94ff:9967 with SMTP id af79cd13be357-9562c000a09mr2790386085a.82.1798348390706;
        Sat, 26 Dec 2026 21:13:10 -0800 (PST)
X-Received: by 2002:a05:620a:258f:b0:949:94ff:9967 with SMTP id af79cd13be357-9562c000a09mr2790382885a.82.1798348390204;
        Sat, 26 Dec 2026 21:13:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c2f76e6403sm33234091fa.35.2026.12.26.21.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:13:09 -0800 (PST)
Date: Sun, 27 Dec 2026 07:13:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
Message-ID: <5g256hazix3cs3wnewtq6gxv7a3aa5m3opjf77atfn62f2lu7m@tfx2md55bsqb>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
 <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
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
In-Reply-To: <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
X-Proofpoint-GUID: eli6CPQhWMNDOn6MSq96w2Xshg33SJKW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX3YJmCOsIID4b
 nci7oU5d2ksfpN60BbmIREBRMCgDedCcJ9Aoq9ynlo6WmiMSkUEnQ3gL5C0VMSSCMQQUTmpMZZR
 4XV31z/RL/uCkvmJxuNIulJKGYWsYB1osm3pZ0eDzll9O6lntT8hpHjVM6e8/hLsc59fNyPYuTF
 oYFjyVSV30f76FXVnXOOR3N2pFn1xk1Eozx7gk4FenMpR9rtMzPudTjOCD2NMEi18AnCSUnJ7fV
 9J6alMGsVS3Mnyf4WiF8S1ZO68IEdL5NVRXw9hAoGVJHbosRFde7HDsSZiNgOuKnIFraKWOJqVt
 cNJg1A294D8WRL10wu1FIp/SR+K0eOVo8VagI5hUxGq7Wym/vGNAh09mt6W5TBcVeQWLXCp8TmF
 LOTTy5gj0A5Er7FD66hOmLuD4+n5B1lW9fAMqP8FkUBjwlY8reQxxq/AeOYwnIDsIIp5rNyxhQE
 X4lnDd36qwAfOOFB53g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX1jFjhu3utfE1
 825qmlx852MW/tV0x75AB3abwP/eLBColZnUvRtVd+WT4WnWN+L6CJXAvXq5F4xIbxLPtacx4OH
 DVK25tXbr/6u31evX/aJzaLtWFKOidc=
X-Proofpoint-ORIG-GUID: eli6CPQhWMNDOn6MSq96w2Xshg33SJKW
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b309e67 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=vo-6GfheqGZHjQ5e0B4A:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270020

On Fri, Dec 18, 2026 at 11:06:15AM +0100, Konrad Dybcio wrote:
> On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> > Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> > is relocatable and the Windows packages only ask for a 20 MiB region
> > with 1 MiB alignment, so place it in the free space after the GPU
> > region.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
> >  1 file changed, 12 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> > index 2311c5fb44e4..d6c09e351d4a 100644
> > --- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> > +++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> > @@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
> >  			no-map;
> >  		};
> >  
> > +		slpi_mem: slpi-region@98c00000 {
> > +			reg = <0x0 0x98c00000 0x0 0x1400000>;
> 
> The reference memory map suggests base=0x9730_0000 size=20MiB
> 
> But since you say it's relocatable, can we just make it dynamically
> allocated?

I'll update the commit message. The image is relocatable, but TZ doesn't
seem to allow it to be relocated to other addresses.

-- 
With best wishes
Dmitry
