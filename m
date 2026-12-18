Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582223;
	b=UXeZvZU17VrJOhtYKzCU1uNyreXpt3Czj31GgXby4V0f/TYzZ+GSvWtSIoXi1TpsmJhX
	 mos+GCMLTGQjcHQyi1noW625SmVFePuWeeqCgA1YXHZUBQYEQtFw4eJLfxAunrZ4RBiVK
	 liVJPgb2hfDQmoroP3F24e/yXC0qcAKUIE5lRQ3LiMUDFKH7pxsFdCHLqevLKB6blt8pB
	 9AYRzAazms+7in3NZSJ1bx2KcyfMjqhmKlegik/wLGXxMCr9EtN3EDeQ9cngb+brMNWig
	 DYzCvYfLWTfPEJMgyC8xaxYYQtMFj3Rkr3tL0Ev+a96iQY4doyf0Ir0CL2X1UCYeB7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582223;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
	b=FxlFzzD+Qz6mi1EpLCksNnq/BTB3d7BuaaD4PTLRccJybeKtx4doAYY+DPPCKgTpsDAI
	 j062pDHrNo8rSC90RzHBG4uRZ3WWmQuGoHIVtwjPZqe7uV0LLCEFu30rBvTbOWHgnILkU
	 8brj9/Zx/sFab70gGoAE8Osmmvy2CvUr2j8fWJMFMMc7mI06KuriLO18jcXO8IwTeL+GM
	 FdiKzHJ0VxUVYzqEo7I2rPId2eXLjXhmow3pTPxIbjyoy4zbR2TTqaLIx6+oM6HeEfjoz
	 tfVeTS2M6zcwMoL+0RvGFiJkrufcLeoyg+Qp9yvatPpUTLzcCwmkhLJBS+aMJ9vapeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVRRnhYC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PqbaRoQl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5345F606A32F
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5345F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVRRnhYC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PqbaRoQl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QNno2637389
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:23:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XvdkgkRlJK8QxzRJVXZClty4
	MuZUP+WjSeSKR1RWDto=; b=LVRRnhYC8TPFoTB9HW8rfEIulySn+jSmqyIRotpq
	J+d4gWysCrWbMBlWBqIRPPjsbyYqGjyx6CAe0Jh8yY4rOIrCFdcPgiOXCmLJ/S3d
	uS4eTE1QJhiCdM/tIseYnJAMzNeLreYjtVAihQYla2CqFTON60RtSLqg/y4n7WLl
	LcBHP2fuSGqVupmYTAgXZI44MkG9+Hlf42mt5tB/0ClvH91VenuKiZHYz64Bzo7U
	SMRoh4+X8MFu7WkmNC8WpsRA+9pZ5sK3t7LG7OtDuBmA3k9uSGoIGHIHuRhxst58
	0cV601f3OFI/StA93eBldXqs8rukiwooFvcpDKiwjgteIw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882n7t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:23:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e82c0d587so304492585a.3
        for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 00:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582220; x=1798187020; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
        b=PqbaRoQlHzF6EVXk68S4rwLNNBArwTxv+4B9hsAZ3E70XS3XFjl0acodWWAduxBmC/
         bnXha8Q73lc5zqOmdVFqs/RfKCxESnX/waFIoiokZix3knuOKeatQm41Zjh2FY4uRVEe
         4RruvFEzURvTILyQ+KSaYH/6OGL0BzzSIr+yx6r/+NMiN0KXG9vu2VN6Rl+oGr8XiApd
         JX/Yura8VBnfUNElNzDAXT56UP2VclKNMVZh26hg2XwVBfFwU3OT47AubuEbrTvdeq4O
         ag6TtSv/cfxJmRJXVrW4PV9VptVlYUpcZovtPMsADtha0XJ//J+tBhwmMknY4x/bhQI/
         15Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582220; x=1798187020;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
        b=t8sRcEpMj8dKY/vJdsWksCMB9G5LHDoM3luf2DZkRtUexyhtfP4QIZpi1bpAxzUf2u
         9vpjNfYUqiZ8L2pm/vcDNGaMdxGc2Lpde/hNBSBYbLtJfsnncmvJbfaqKitl3gdBUDqm
         49eMoLn3tL3LB3CzNKqImmBxjbGLyFcL95MBFWZ0tiTgVCyHjZJUuXULlBs2B700cc2m
         +VY0vBdoiwNPHxQyo2q0jhMHvNIgr987jYPvk/BXzZq0mH4yksqcPOMLV/8nIC5ubJmo
         PsOkvYB8PyzVOmJuiKj7lugS0+vERJiHI2Fi4+i6HoK1uVvVIt0UaW/LHTO6MLCXXsrV
         ipkg==
X-Forwarded-Encrypted: i=1; AL+hErENhmj3TtSUf7XnMBl1hO+CTXp0f9PXtxSxskUaz+XetLOciglwtlbb2kE9yMapFnVT9Nz0fmyCjbWtQBW2xmgm@vger.kernel.org
X-Gm-Message-State: AB4q+uF4g2YI+2CgbzvvUeObZKUwNtmp1IEDbrpNFy5Gp6mtuZBBza/g
	aZ1kc6G4hFghnsQaEA633MKA09dM6DfJGMz6yJM/gKP8YrKwc+lEXdj/HgSxRGCS/fuIzggGRte
	oyO9ybNV8iaU04vYyB1xLsKmP2N3nXEZdwBtmATqdvsXZ+oJqxLpR/30lOOvHTsL96NEbaECk
X-Gm-Gg: AZFdTZfP49dnbqdJpX9Ic2H6s6+05GVfwmUNMpRAZUCjaKq5AIbDQfDo0AESQPTVQc6
	1z3NRmseiCMCJEQnMzMnoSydpTtHpii/ecFL6AQFS3IB4e5jkuNBWRuV02g4Tpsizzt38E/Qjsk
	G5nVheNBbmUHttkS4P20C2cyYAlLaP5lA+xsajy4aSFWRVNqjbL1J6Lb0GkIxBSgprlFxb0+nZk
	ydNmAd1kZDHJiR7CvzQcC49gLeIPoA6wNZuQZbB1acD9712uGT9xojX8vg4Yruchv13p9WpYCwp
	0pTm8UsqSlEpS8xWhxk5kK1sL6KRIv6Rv3UXqU9HSwNe+rEeqCQRj6HtPPH3yPItCOeBFYfEA3H
	RnQdYb4ytydTGKH0+caiZDyxxzFIBC5fJ/nJl3rauPmbXC6FuVrVn7563ij9n2T8wHkxEh6o8SJ
	Y=
X-Received: by 2002:a05:620a:4448:b0:94c:998a:1214 with SMTP id af79cd13be357-94f13364708mr839432485a.75.1797582220363;
        Fri, 18 Dec 2026 00:23:40 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:94c:998a:1214 with SMTP id af79cd13be357-94f13364708mr839425085a.75.1797582219706;
        Fri, 18 Dec 2026 00:23:39 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm7436836f8f.57.2026.12.18.00.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:23:38 -0800 (PST)
Date: Fri, 18 Dec 2026 10:23:36 +0200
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
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
Message-ID: <bix4mmkbhwdfbxugu3ijaimijmgokm5lka7edplkeqfyh4xpiv@jogi7uwx5b77>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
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
In-Reply-To: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: L64Bz9jHQUaElD1uBNhkKq-o2vunasEE
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24ed8d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=2EMTYWiyvM6wCbhyeOsA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX0roFa370XP7/
 yOCOcIfG91kHyBYq7843g8FXNxa1c+beqdTYI4VdFtJsix/AkDhl+ppmatMts76EIoQKnbZeWyc
 GjzeEvC4sGnBtpg6PYSU0WWmv2WCW3PbPRZj0VVenovsN/j2EyMDoMLLV79s/kyz5QZUqu9tfYA
 RnIO2l3m02VK5ySKqtstNa3nvuRdjH2XJhU1AsPF6kYsea1EpCd7hpwZXVPJ3UvrRJtxWU0YBNu
 EB0b1wuou0DMILA7nkd6fhHUVFlDH+TDseGE2vwuAeRm5vyuvG1MmyzhE9JSpGmFCUR6nFRL+4m
 Llqv2JW2Gh62KGON1UP21zLTFe5C5B8icQ5JegWwG1WtC8S5Edkdlu9w1D/naac9o/fNPu+EXzZ
 Ka6yrQSZTJer7JA2MIikcn0h3jnvLPMNfSGIAPjElj8Sh2KaJNXsdQ74Puwcr1x+RI4L1XOSmKH
 BEsdRt8Su/VS9uRlGuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX6xlVawt/Ygl+
 +Og/Yd7CymCnN1+EEv0hxuXEEw8D8aFELodb5BdJ4+lDoALr7CvxeKGqeu8wdCSRoEsmkvKrRk/
 A4r4qQbn58VBmlKVnpuB3Edo9cUgeyU=
X-Proofpoint-GUID: L64Bz9jHQUaElD1uBNhkKq-o2vunasEE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-17 21:45:32, Dmitry Baryshkov wrote:
> The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> which runs the sensors stack. Add its remoteproc node together with the
> SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
