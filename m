Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884170;
	b=RF5VEMIK9x5daPwSCI1Jl2sex+w5WoMOhRkDrI81InjchPcAeoEnU8JdvYBGNh4Mluw3
	 ZvQCvmSrGwmGiKc7QBLQf33rPc/IHrvdvdcRR6y7MZIsKtdImLwURY4VoDPDlYtsm85NF
	 qiZw7ZLGFqjY1CRMPZPic1krdUXmCyZtjkBz85IaNQ7FLJ73fyqcLy2zeQ3HrcI1063kI
	 0XTzS7BXKIsdhWPosZkrAbk6Z+qFXkcl9Rw/rIZGHfoYtsWl7fd+oaM6+1nmzkBFL3/NC
	 hjTqUDXIp58KFyYqbnjXlWxhe8PCSvarE96MvMcNYU0j+2ENW+/oUqjlzftLxuyc2og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884170;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eFI0UbJKR/isQdX7LRBZk0QqcFxAtbd+sFxVPTbqKgk=;
	b=zKbFcq1x12FhSoDx/8Dr1kMen5A6u/SACGGk9OPbkSixgxodthThSxg9Ohkt94X0eXND
	 7whHlpyNx+O6xCvLyBUup7J8b8lIFLmyp40PpGJS3Cj2x+AjZQHi/3lSjooi2hRn3U9io
	 7wLEkVrFC/r+DkVQR0yP6REXUmMvhLGEZqx9ua4CHNlLZfdsGp6E9narL7EWB8rXvqrgF
	 IsIAMMj53W9m4F7a5h3aTGbLe/rHQcfOoz3KvozQ6s69UX55DBpKwKO4ABMNSLljvOre1
	 EwUkfYsx+WlLsC4xID6AlaXAzRgY6+mXnZuechhwUFqBvmpFZOBcjdasjFeAMegtfuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2V56qye;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EAD7ZdXo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E39E1606A31D
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 06:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E39E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2V56qye;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EAD7ZdXo
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6GVUT217749
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 06:29:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eFI0UbJKR/isQdX7LRBZk0Qq
	cFxAtbd+sFxVPTbqKgk=; b=b2V56qyeebkAncLivnKpANiVdL/I9EuwrMSPyy3J
	cZDMn4Nd+Gv1gltpycxUDrY7Tmimycm0x38GDmkQAMJaunxPu/7TLNGS7Xu8+hwZ
	PFq1o9q9kCpHmisi7DSX4rYkU+neladivk5gQqBXPEU4k4pIaHM7/zYxpqI+erVO
	Qw6h1rS1WjZ5UCLhsT7GrnFt4wO6V/4k2OoVB8gwqCfoRgn9MKHrsEx5YDgmSh3d
	cBOssDwoPhyJRlwV33Ol2Fqz6TNzS0GH96MfqmV6CXS18kL/XqB3GTvnO7EFtBLW
	rH6tgD6bXzhh4et3MzhB5byoEUH2Gr38vtI/laoVfSBF4A==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqkcd4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 06:29:29 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cde02b50dd6so472066a12.1
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 22:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796884169; x=1797488969; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eFI0UbJKR/isQdX7LRBZk0QqcFxAtbd+sFxVPTbqKgk=;
        b=EAD7ZdXoG+k542ldmzZfN8xcoKXKCz1SMhaXwZFPtRmTn10zg9DS4TGartjvpzDAUv
         6zPJ1XIf/qVW2zBVORxsexvzhMeO4U/AhPOdhmmU4Y2Q8gLH9olV7pPQN5h1ksFP67W0
         E9Q4EqaWjeT35B0FlPEActZBPMmMa+hkO4YVva9WAe+D1QdabfEcjVVaeb6QNggEuWSj
         Wrlr03mxpEU1vv0W+VWmDaMueWmrhhIGSYLOC7rPal3BT6Q0vVfJUdEaSx1j1qBVKUHh
         3FM0eoPG/GNsQkJn1chNZYcEc72Wguxci9v7j3N8MAZwhC3XzKKvvmwWPgqE7GnorpxM
         zmdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884169; x=1797488969;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eFI0UbJKR/isQdX7LRBZk0QqcFxAtbd+sFxVPTbqKgk=;
        b=ifK5d+7M2XVdyMllCzUwX5R9KNENFz4T3IICi8DurIDCoBGT3YdD2Nu1kZaidWeLrC
         z3WQBeaH8ytpdc42UE0pRh1fNf6DYMG3Bn/9a07/0DBexuxzYUn5gv7zBoDjHePWqC5O
         HHM+Ik5A/NxmYLZO5KJvL/u989BVFtUvLM60sXv6qWPacC0VXhrLP7TlEFSdfgEl+wIy
         bleRi1BnQKGNreJJZYIIkRgDAEUf9lDKZQocsYD3xoZ7+fMyDSzhvQ7rn+tMZObtavTC
         PXzWBRvhNt65WnqgCezlhmkC4PCDna3HCMwl0szmnOT9gd7+TaIHGz+ToTOxaW9U5lSk
         Eo/w==
X-Forwarded-Encrypted: i=1; AL+hErGoFLSAEMQKtI7g1pZeMFUjA3McfbG+D0p/pLttzXFfFG2W0YFV4ZJbZXuxG8urT3w8mrKT3homxIEp5vsGvvvY@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZzVEfO8C3foP9nBFiXR+Ole3AsmGZdAcvB4li+4yJjpxpSodI
	5v4lY8HK7HfN2XFxSLyl1s/qFYGHjF8s8HMPElqlJzvutclX16Yhoq8L9U1PmvFyefjinIypU/i
	guVDcsmwkUXL/2F1J87JxTsoNq7EwpBDytTc4cLKHzeOKqeu6ojbtqY9rkY9I0N9tQ/sDkBIT
X-Gm-Gg: AZFdTZfL9VQ+h98f/H9NY5+c7mDH9saCwfD6GWRIUIojHJ0XTLWBW0GGtTB++kf4Zqh
	BTbolk1pN4pIdQWxuvMDnSWvFMYObfV+8Ffd5r2Dx29SmnUk/Gm+S+lGwDR2UWOlcNFrnm80aU0
	EdxAU1dgYv6ZblWWBi3mVZ9N0R4Y1+dHrc0wIwkjt/lnWrzj3t/ssDmhvPHWv1poqvtA+Hgc+ZX
	5fV2/yCgEDE2W9WcU+YKugM/n01kZkj0R0qVif26kCuDHpsDdN2a5uxdvvpaVqKzTFctZ1X9rC8
	Wswm7JCVZ41kMd02ADA7hJEmMZ46CteL1CImPgtdmYsUihI1DysGrTgq0tMieDSX9yICESO68gu
	3nVKePfr549U4NMS74nRMhHjEr+PccfKSjfyOsozRX5M5XnNeeVglOaj6/kA+mAKi+YbFEVLd2L
	ME25S1kB3TpdkuLiU=
X-Received: by 2002:a05:6a21:4d89:b0:3e2:91f1:387d with SMTP id adf61e73a8af0-41dae6b2f47mr1298744637.19.1796884168472;
        Wed, 09 Dec 2026 22:29:28 -0800 (PST)
X-Received: by 2002:a05:6a21:4d89:b0:3e2:91f1:387d with SMTP id adf61e73a8af0-41dae6b2f47mr1298724637.19.1796884168028;
        Wed, 09 Dec 2026 22:29:28 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746e81c0sm2810056a12.6.2026.12.09.22.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:29:27 -0800 (PST)
Date: Thu, 10 Dec 2026 14:29:21 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Message-ID: <axpGwaUF08fGOtHN@QCOM-aGQu4IUr3Y>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-1-93a7dfcae3e0@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-1-93a7dfcae3e0@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a46c9 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Rtikj8gkjaPrLKLVVY4A:9 a=CjuIK1q_8ugA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: JxZDZOmvSVvo6Ex76BbScyArHcdZyr9t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfX3+wM5PyTsCt2
 W0PSgDoUvP9cK7I+mTEBiZ3bBbzWP/JLLCKcGDuzlP4ZKLTapG4tjyA1lKEj/e8KwaZjofTyM4a
 ViV7jh7PXbSDUqqR38lIRPImTfyaxV4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfX3eEVakIb/s8M
 BGUO14izxWzWahDmQhD4lDpDOJtTRSnA8xg4PWHjeW72LHmMFV+1hoqvzUKeOe+SDawQzKvrfcN
 kSYx9jfLvW3pQuQiBJnABdd6grX5Y0OF+bqCp9gybYgTv2fkW0CyYgTC87E9DAfj8m/hpNPX9IR
 /VqjOkPV8E8kdBrjjxW9ICY73gWU61oOhK+nxuSuF6EiwzZSmF3CLQ8wAHhZyt8J0+sSH1K6g5U
 NjA9cB9aIFpdDJBlzaQCKagj8PmeUnFTBNojul0IbeNcUl8PfG0txB0msZiMBTiwvn1GbUfqSVz
 6mfWEfjsCgvIZ2+Q4fnZmoUPLhjt9U3CaeionapywLW4Sw7Qpjbru4SuLiwbVO/s7YhFQ9MAJbz
 uINy5A4/Y7L0vjNKW4dCl/pyvz5LLsq/3phjrHAH0rQQejcAwflv9IPYI5hQC6u0GoVjDCwKSj2
 A+M/TuH2aJhGMMgzrpw==
X-Proofpoint-ORIG-GUID: JxZDZOmvSVvo6Ex76BbScyArHcdZyr9t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100025

On Thu, Dec 03, 2026 at 08:23:24PM +0530, Anurag Pateriya wrote:
> Nord boards currently boot Linux under a hypervisor that manages the
> IOMMU streams of the remote processor firmware. When Linux boots
> directly at EL2 without the hypervisor, it owns the SMMU and must
> describe the remoteproc firmware streams itself.
> 
> Add nord-embedded-el2.dtso carrying the iommus of the ADSP, CDSPs

I can understand that el2.dtso will be used by "embedded" boards only.
But from the essence of DT describing hardware, I'm not sure we need
to have "embedded" in naming of EL2 overlay which just adds iommu
description for remoteprocs defined in nord.dtsi.

I suggest we simply name it nord-el2.dtso to stay sync with other SoCs,
including Lemans which has gearvm vs. embedded variant but also names
EL2 overlay as lemans-el2.dtso.

Shawn

> and SoCCP, and apply it to nord-ride-embedded and nord-rrd to build
> the -el2.dtb variants.
> 
> The base DTBs are unchanged, so the existing hypervisor boot flow
> is unaffected.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile               |  8 +++++++
>  arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 32 +++++++++++++++++++++++++
>  2 files changed, 40 insertions(+)

