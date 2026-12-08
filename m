Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736179;
	b=giFpcT4TAWpxhStq84zuctzfjsMbc/aRpZGzxqb6JP3LzV7ldpLdNXWlXyYWuMdfqX2i
	 jASQWOAL7KKWZTeUE7ubuwVyHT80kqA4Vde9cVDtaglLWNTjzqqkc5eyEKc2WZ658Gydd
	 mN9MxRHL5TwzZB+d/d7HDu/6RfTUrDg1z2nY/LXXVFrzOoRzpeE8xz3WZlOEPC32SpgEN
	 hWaFLsiz3SI7YvjM1Awe+ZWsX/IhnKUHh6R+dsib5+wWZD+QZRtdAWknK6Q03MJAxozNh
	 Km9x+/5UOsPEKwqXzLdYxziVIowTmgA00Ekyx7qUr0zqcKVaMd/XVp0RzXZYO11etxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EbgNHpq8DfZ1U6lok5pcv1+GtMoiJDgmsNvhvlO1Uvc=;
	b=V+kYYcq3TvjKlJQ71Af8Cv7rJYcOi2SRfwQ0TEChmtd01YSXC+1iP2CPQqmVKtz0567G
	 Q4ZwH2EWzIld4SODGVEzogrFdA7com3dETdnwqJdRnk/MEfzYsPXxtQNVGQ9jGCb++Rfz
	 vZG9vBZ4TvSV/k9mFnBpyKv/PBFlZZzqpuFGaE+tNWJsE/b6tthLOYVBI4XrkeFXGbSgB
	 cENXCLbod4DhrWtr24ECU1vavALLDWyx1FKPY/CT067iYlTgHppMezWKE/VtCS3iHx9a8
	 oG19eh8ax5SGkk/fDWLdb8jMaw2FH94kRBpnsmEQyXPQoHgfz8MYYKsudLvc7Ee36Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFiYEzVQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPevgDy+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8260606A681
	for <linux-remoteproc@vger.kernel.org>; Tue,  8 Dec 2026 13:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8260606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFiYEzVQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DPevgDy+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBC2I1766263
	for <linux-remoteproc@vger.kernel.org>; Tue, 8 Dec 2026 13:22:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EbgNHpq8DfZ1U6lok5pcv1+G
	tMoiJDgmsNvhvlO1Uvc=; b=oFiYEzVQUgj4D/xEHnQ6dLughjbgZQgRNyP4hsh4
	KowzLLXUYnBmeGRf4lkmdvDc6AyzJNmfL2bpr81pMYKSIVLhAoRPRaC648svqqEU
	9wiovF6EA70REvhx+y4dTtbXGAKC5+KD7KCwe3ZruelfDjsMxKwopLXW54+cU4Ym
	Vg032LgQ80VdAART2uYqnbR2BTMTxpJCWCG90QbOfHrmWoE5rezr7B3xU43lqWSv
	a6STW/TdJeO0ihv6vyfPL+E9fF2zLO6wJBptN+f5SxMBqIkJBUA6GZsgUyb0762O
	F98yW6GM5WuWE1p7+tzrPCT5dx8lWbSuCMM9hMPuIQF4Wg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fk28c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 08 Dec 2026 13:22:58 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso816684a91.0
        for <linux-remoteproc@vger.kernel.org>; Tue, 08 Dec 2026 05:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796736178; x=1797340978; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EbgNHpq8DfZ1U6lok5pcv1+GtMoiJDgmsNvhvlO1Uvc=;
        b=DPevgDy+TYQIaFGez+s0SKijWsFmHbBTINxn5DRvRRDCmkwXTLPq0h/3DDksjLi79d
         7uSMQfpgQdrbcmVshkYIIPklidHWJOOihFjcjYed401JUe/BIS4zOE0gJja3/Blyx+x9
         r3mNx0Grq9ZOVnaseUCGXW8RA5A4SLZ8BgHwPvSVwsFcULkffTh5o5f1bFhgTCzyagPF
         Ebb7Sj9PeXtgoE7+Rw7g7G6pVSovBTm3A166gkgyyyahsyU5qMxIFEwwJdNSdKxBU3tX
         zRdQ5EqRk0ZcZWxMB7pDpAQFGkLQs+vUlGYE/xFikop5BDmTgbesWi0kGlpYhvraNnG8
         QopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736178; x=1797340978;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EbgNHpq8DfZ1U6lok5pcv1+GtMoiJDgmsNvhvlO1Uvc=;
        b=U9k6dvCoBqoE4oMRbokQgWQfw2h0rIhVUQe8XeApluTd+gUTOOQCm+AerovGOS9cn+
         ph5szpcYglHokxZLaEPSGLckfgOxU6ErsnSvVXOqiyx6CDmQ9GB0MxbVq56pAiR+nNdP
         OCka4UdqdwAT9hBf9o00JRU7j/w1qlCT2D1Umn3ktR5v/rH5ZAz3q6TskWLUZogkTV0/
         j2O547IEHN07SSo+C14BnhciJTxyEh21ZfhvRcNsiIlzLSKt4vEfMJoW7BiLukmiyZNl
         ji2f01W/+Bog0yFNOxWREvq7HuMXcPgNSA451zcbmDiDem4BGrkRm+tEA0sxL8V+62+G
         2I2A==
X-Forwarded-Encrypted: i=1; AL+hErEJf6p/Q53ioBjPypyOkMknEsRZdwf5OLitP5Ro+MOuvwQlTwqWeyTNonWLKeLpgOVve8ReTRymxDtc0pZBnAI+@vger.kernel.org
X-Gm-Message-State: AB4q+uFJCNN00w3d5AXBDycjnjr42om6T2Ih1HHpjaJE2Khvz5iAynWC
	ORfcddeCgGkoSqdKCXPIdnCIP/TfSM1RmecHTp+G1bL5jq4GyGvJBdiOptRRm4iGaXuioifVVPW
	+tJb9lbDPWmsjG3xyTzoK0Xl8nVyQ296sIwxx9uY+McGRseX2nPB/qIKrkV9bOmI9X48BSTE3
X-Gm-Gg: AZFdTZd3Iek+QoIT7OICHHA4ga/YucNFmTSv+qznd12gN/11RZ5Iz309slwZMIfI4BT
	T9x0p3R+xiZ5L7UYCTHeprjxgJEef6X32f2iDpi43qZUuPvuyCy381ioGYx/QWvoOgjVgn/y18E
	iKDlGHl4nr1H2gEuzMbQP1EPBGDsh/jx5d/g3TK+myomVR8yrgnPCLVMmItcW5gDecI0G/YaoPF
	XIVINoMrGP1u3WA2QL8cedFE5njmRdwhSr0/BRgGrWlVejXBYdV2VtnvVSEPVmHlZRxw0iWHRxo
	vkMxlcwa/FfFmM19u0I/1YN9lQbLktWXFP/yKByksaEC+5Pb0lsw9hnXXMILxaDq8uog4uxHmn7
	r4CpC37LMuvLgnwMJYjnRzSZOL2uQhARDpIqc8+XjWAWoEXVfoi06vSn7OUK0n5W2I0cSBxhNAT
	RMtV+ip7V1dk2eWQ==
X-Received: by 2002:a17:90b:3146:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b5e0692ca5mr11512100a91.11.1796736177547;
        Tue, 08 Dec 2026 05:22:57 -0800 (PST)
X-Received: by 2002:a17:90b:3146:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b5e0692ca5mr11512072a91.11.1796736177013;
        Tue, 08 Dec 2026 05:22:57 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc846csm4315039a91.13.2026.12.08.05.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:22:56 -0800 (PST)
Date: Tue, 8 Dec 2026 21:22:50 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
Message-ID: <axgEqo0atUYV47mI@QCOM-aGQu4IUr3Y>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
 <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
 <712d794c-3800-4904-8318-f36c5384ab79@oss.qualcomm.com>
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
In-Reply-To: <712d794c-3800-4904-8318-f36c5384ab79@oss.qualcomm.com>
X-Proofpoint-GUID: W-gwS2gNBKkITrVkLBDOB7y9TAv4-G_j
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b1804b2 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=M4rgeyPDLdse441410cA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX5OcVfr2LDJoa
 lFSxCuk4TRkH+Hru2WUz7GCA7U5salucoCXz2K1NabYXiswTdO0vNF5bW9Do+g00bnyJuedMQtr
 ggI6wRK8pBbgzlt6yHrjgmc6LfwVjK0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX195HjV7iGcXR
 Ie+m/8QRKwK6CfxQQDyV/CbtHPjzudhbDqBg4H/F2JgeWkKpGVVAkx1MXzogQ2TUEC75b7hsUJu
 4qWtLOQkiEBHqDVc7Qd1FUH5jVFezp6PpyoO5uh/7dkyRiF+TGoxI4b3Mvr0GE2Aeupo+d5dRdX
 EarXVHN6m9lnTflVNwaoACweqFgLSaYCfkC9KkuPB59FOjfDnCMWqtv5FT9u9G/Eh3uDEUfw5WM
 BUeoAAPPEw487EirXAS47U2kO1dj4O8Ppp4RUW4ujEyNUNY8Orikbk1EVbIoIHORFknIwDf+X+y
 5Oyx2z0gAgMPy0INx6hhCXdLnocPMPIugGLothxBcJvQzJtrPsgFIHLwLZgRlGly/HF+g/pGBdC
 dOFWHA6mKJsI50dBFAWD+bm6FZADiGI/xEq89eLhgo9U/k+/IPTomlil8+LpHPNiHro1/G9Ylp6
 cpeu0P67A2dgOWDc8OQ==
X-Proofpoint-ORIG-GUID: W-gwS2gNBKkITrVkLBDOB7y9TAv4-G_j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046

On Mon, Dec 07, 2026 at 04:35:13PM +0530, Anurag Pateriya wrote:
> On 12/7/2026 4:14 PM, Konrad Dybcio wrote:
> > On 12/3/26 3:53 PM, Anurag Pateriya wrote:
> > > ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
> > > Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
> > > describe the firmware streams of these remote processors as well, just
> > > like the ADSP, CDSPs and SoCCP already covered by the overlay.
> > > 
> > > Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
> > > apps_smmu_0.
> > > 
> > > Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> > > ---
> > 
> > Why is patch 2 a fix to patch 1???
> > 
> > Konrad
> 
> Patch 2 isn't a fix to patch 1.
> Patch 1 had already received Reviewed-By.
> Since the adsp1 and adsp2 is enabled now,
> I added those as a seperate patch instead modifying the earlier one.

I would suggest to take a different approach, adding an el2.dtso that
can be applied today, i.e. enabling ADSP0 and CDSPs only. We would like
to get a linux-next kernel/dtb that can boot Nord with open boot stack
right away, instead of blocking el2.dtso on something we are uncertain
when will be accepted.

Shawn
