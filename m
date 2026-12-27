Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348360;
	b=XsAR4ZUf/nfhTA8w3Wl+diaS28tVo5P6zK+kuI6xwUA2h0t2GsERjYzHrc4/VIY+CAzn
	 DbLFJUPrXwQ6NgPp/0Tmlgaegbc2B0hnpy0JVOULvW1WTIQT+xUVl64fEw315fgig+EB2
	 GrD5fnrRKGFaMRaTKB7Ed+8OwovG0PwAWYgKHInhguHdtrnmHCZE87/unUyks1fZ9m+8+
	 24BqDNTK6X2PJAl6RfuZekXr3jH98W/a1I49VyWWyrvdV1MNWyqUf3Xnp8EIiVvF/RcJ6
	 avjHLr/C2AymbbGcwE9437/Emn+01ZgsBOxBsktK895VDogSt/Zzog1/+RccmGLzECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qUHwqvoJwIteGiyMnWuteqQeLnJcFFcT9d0rO7diQoQ=;
	b=WOu5oYflJf9b/UYe0Y6n5DO984tTSHR1yDwjky6xjasNUzhCf2DvjVORQ3/AYJqm2t89
	 wlLv0C5mrmrg1hYNiQgBE3ghztcKV2Vubu4NTYPym0/p3NAg/uAt4izwl8Z248VxALbw+
	 GNZrw3wDTKSw/yARFQDE2j9Zl8RCeu5neOfdxDhPWwg1ap8FHsmCn0KF45V+luv/PTEns
	 AWtfDjWRn2036wDV9jiBS4kGxdgeUY++dpEGfys24lHSPHmFuPE6Bir+Nrw9h7pKVrCj7
	 hHqOsXP0Vx+eECgn3QYnvpvBu9VQdMbWW/H0nczVv0u/l9gPzHZfrEzheiI/hcEeCfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+iyY11r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7Z9A78O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A653D606A31A
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 05:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A653D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+iyY11r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7Z9A78O
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4RLre043505
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 05:12:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qUHwqvoJwIteGiyMnWuteqQe
	LnJcFFcT9d0rO7diQoQ=; b=o+iyY11rRxNKm0oXVGqVciVT0SoPvalpgVDYfnbF
	ZxoWIihpAWEmHn1BHIFpT3pItapTNTomh9ISyLD7OlOWnVFQMcf5Y1x8watoU3Uj
	hOpOzJD9baJFqmIPrZA1lnaPIhgrz5IUQZjFQJjA95n1NLTNmCzSNcZMttFT8VKc
	4JH3pJRopvIy1lBGr+PUafWrgt9LqS6fXtBAhqNMMmrGkgtMjSPObN9elpzPw0PU
	QvFkTcM2FpkeAwx9XIH7GkegyPjTR1YTng8OTIQDurFsy/IgqQ2LoVgLTDH2dKNz
	NT5eGclRN/iEYhYv1fgJz4+r0iZdrNT3cNMISmegOotQaQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fa2fn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Sun, 27 Dec 2026 05:12:33 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9528b562a8eso480555185a.3
        for <linux-remoteproc@vger.kernel.org>; Sat, 26 Dec 2026 21:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348352; x=1798953152; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qUHwqvoJwIteGiyMnWuteqQeLnJcFFcT9d0rO7diQoQ=;
        b=C7Z9A78OlTAR2L5NNq0Eg7RnzVZS5MoXwTleTPZrM02ZqQ14/Zq3h9jPj9DeiiwIvV
         kBiUN8fBx9XXbAndn5tj7vCfHyzNHs9lhvYQ3s84vwmtpn05G7E9im6ovS1CUKVBIWo5
         YE1yyeJFDmecdu7PaR0wsjjuQ82PcoYgZAAFWHTTox36am0iewV6Ny95MlRdE6bdnnCb
         sQ93YA+VMQ3VK6gx76E9ttzdq95czEcyyww4dLBpI0SR/WwzB/ouRM+c2VjQPf63oGts
         yHUkiP5EXEKXChNV76va0Vs7RTlEUCapKZxyczPyNsis0HumE5CkPUHU9Sn/fvq+tMBF
         2M8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348352; x=1798953152;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qUHwqvoJwIteGiyMnWuteqQeLnJcFFcT9d0rO7diQoQ=;
        b=1uWufa8BhBoUce58V3G/X8VCJ1XQXwepGqK85XkL9j3uS9xM6f+bUTcv7WJFGFWLkb
         KGN1RAvCCShm4X83WRffmxlaO1/tLJVAi6d+DshI6YofEXuKlnYcvS5ziI8gNiR3aZ1E
         9tJ4bGRhm7iDp2awjRxIxLmMK0OISuHpsUlrUaca56o9K9DYyvrRPXPsdZV0ByL1hUeV
         ctDHO/Kx3WRseRRN2HLxKUlaEpZJtCbfsu2vJCZTp8nlK4GxXTXPDqdSQMiMsTng20wl
         Tt7hIynWLl0n+ftJr0EGm1xPaOU+VAihb2cNWSwFJdJo4G0Fjz8iGPcAJnLDs0vcEj/8
         ojeg==
X-Forwarded-Encrypted: i=1; AL+hErGUI6SRmRBaX4HTYsQlfGG21p/qo4f09ldCrPBZRbqtBPbUQxH/ARM5kpdO+f2kmUMvJ+Hv/aci02Vnzl8O3iZ1@vger.kernel.org
X-Gm-Message-State: AB4q+uEvJpd5kmeyayAPEXuOBo2vzR5txmkFum5yQs5mNbkC+3oGCQd0
	2tbfCSC44pyx0Kpr+lGvQc1S+oEIzBLXsUNXn1bgx/iMnDvQhTb6fNygyGW21+lajJEkH3KEE/M
	OXCt8Dj32XQPH5VaC7QyiTzeJ9MzWFcHzxsfqn4174kkJ/GX6NJKZdPJEZRv3crg1j+q/qIGL
X-Gm-Gg: AZFdTZeh370jBNCv6Pl45BfZ4oEpFADdTy5FHlGsFbY8evq8+IW5UjXGsSSSk2t7pvh
	RcqMtMbDYjBz0N6bYSSlIbvDlgPZTcuRVsCNY3JX8tVefJvRizw7VSQJvvFT+OTkfZnA9zHtTn3
	+EsHukAHEayVjHAXQeivg6TT6AvPLRcGOWkBpnD0F52F+5EChDHso+HReijHsqb+IA+BBNTcdLc
	fhlGDoa8UnzBjXwgpOgtlWZqAXdsXgqY49xkEyWgtXb24UfKR1rU7Knv1A7Egr5sp/t3svn6fR/
	EI8luoEgETxseRWZxVaWQ5aN+VVK5Le01fPk5Du44rW4/Z2QvjnSLy2YHmIm277wkPpGZJGoqBA
	aITJyLlB82+j4r9pHrIWmbXypOH9oW1WXnbJ5KHUTytb1M/kQ4rlGwem0BoZzcoR+deOqnp77gM
	7qgQ+7mBkIE1kf/n6oZ4fOPvDig2b61jekjrdg8iy7o19crjZwGmefq98jGSCWqjuNkJBrabGd
X-Received: by 2002:a05:620a:c41:b0:94a:7ada:a2f5 with SMTP id af79cd13be357-9562ce9a26emr2739425285a.62.1798348352198;
        Sat, 26 Dec 2026 21:12:32 -0800 (PST)
X-Received: by 2002:a05:620a:c41:b0:94a:7ada:a2f5 with SMTP id af79cd13be357-9562ce9a26emr2739422485a.62.1798348351707;
        Sat, 26 Dec 2026 21:12:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5ae8cf7b0sm2815159e87.77.2026.12.26.21.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:12:29 -0800 (PST)
Date: Sun, 27 Dec 2026 07:12:26 +0200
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
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
Message-ID: <76sih6dyen6c6msxkesqh6qy4q5ytxyq55bhxtunn7adtz4srq@deeirrfkom22>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
 <9371d52b-7c2b-4326-8e49-33241de258c8@oss.qualcomm.com>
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
In-Reply-To: <9371d52b-7c2b-4326-8e49-33241de258c8@oss.qualcomm.com>
X-Proofpoint-GUID: lbjP8DoqlCPGKi464LsKOFWQ1qL-P2iK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX0wT+zPY3Wkvg
 zfjHFPOTNOZ10h4g3gCcCleiMTEJG4r8x3gu/qzcaFv16HAWMcvyJAM776h0S8/TTtmZ+WUcrAt
 34D4igjyMIlgVNIvUKpgjyA9zkRx/N9r9S84oWLo3IUfiW1NBCuLNFiYtzDUi6VgoqWa4Z5VrlI
 rje/jK5qNeZER40Psr8hWtoKIJBsI2H2JUqcCJTwu5l64k/pCDEnveeYWuVnY6OZkaWLQvEd+uY
 1rBiQVmVSpmewunQ3zPOAYz34RyLA1L6P9/dpxwPLKR7DMKd21Lzp7v19GyhMHr1OYjiZqxWDs7
 prQO9k5/BRZZoe+Axhgs83T2rfUeWgApdCHBlPUND8uYMcnVx772xRyAArWXAT8XMKWJwyI12M+
 i9xTOdde6FIyjZjQELb/BqTOTpdosDa0mU9JCVzXqX2VF6vKCC86Ng3wPSjgdb4G7X/SbzToYYG
 hzhzh/d5LdsAqMEcyUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX6vUEEDRonKsr
 rahe2MeVMfa+1EkW6ekUxeE9axzHQAG7kBEmqXq/FBBTEZqp22VhMGnh0iTZPyD60taq0zbcTt9
 lFGA8wUvSulnfd9rb7axJrJCQ23Xq6o=
X-Proofpoint-ORIG-GUID: lbjP8DoqlCPGKi464LsKOFWQ1qL-P2iK
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b309e41 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=JMF9bDy3bX8k7oQKLO4A:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270020

On Fri, Dec 18, 2026 at 11:04:29AM +0100, Konrad Dybcio wrote:
> On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> > The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> > which runs the sensors stack. Add its remoteproc node together with the
> > SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> > +				fastrpc {
> > +					compatible = "qcom,fastrpc";
> > +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> > +					label = "sdsp";
> > +					qcom,non-secure-domain;
> 
> Do we need this? Or could the driver use some adjustments?

I'd keep it for now. At least it matches all other SLPI units.


-- 
With best wishes
Dmitry
