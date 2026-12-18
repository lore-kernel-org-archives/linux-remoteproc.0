Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582612;
	b=U7gpI+N/z/CfP2UtHQdF+Ihz9Gdu1N4bpl9vMaSMpeJytuc6ln34wXLBSk9g0LVtAQnk
	 GlTCY9/FbuhPSPBVCjvF2hpA5jfZ50Bpw6MhHPHIdp4YgsTN/ZClkz95zeqSQw1i6oeXO
	 MKGd+lVX+bpzmH/6h9O4HngrgdA/CpMVD0l1EdeVwmVRgxaDXk+SMl2kNRf8XjKb9cEuP
	 tYA0scaHbvGQuZg+hj9NRyqYPhVkptujw7H8hAXdtlbbhbQyfMC3GoMw/X9LNbEcRJ1ym
	 Pa8JxctCe3//i6oqdgrcQk0eVtfqW2WAxH+2TK+AoQGrFTf4KCkThkyIPj2I4IaR7hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HCz0GP0Rk8fWFDheB8m1Ng/4wnV1AepDnQd5YszUQPE=;
	b=at7IdiND9fzJ7ofueX0xtbhnGjwJ9/Str56NyQjB6Uc7Xyv2Wj53v9V0DP5OUHs9lHmp
	 aX9haZZTu9a4+IrBVEhV19O6ObjFYtePRpLIH2JCtKyO8EpAxAlx/sBD1vzMpaskOIPza
	 osCq3TYtZtOs1a64+cz9HyNm7rFe+NW+iJpcmpKnnJoHARIfUm2eE+4gEPKJJqXQ/8v8f
	 SNn7XAHaKmMAMIUElEnTOWDy/dlXRejyyrDDRI5nhn8ZqOatuR2yOA1oUqras4syoGPxU
	 woxQBx24vT1oPsfFf2TB3pOylsHeOmqDmdC4TDO4qM0BTX+nMVTimSx2gAiuBF8i7rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpXgNiZI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpm5sapu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26BD606A334
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D26BD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpXgNiZI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpm5sapu
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBGq1837230
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:30:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HCz0GP0Rk8fWFDheB8m1Ng/4
	wnV1AepDnQd5YszUQPE=; b=bpXgNiZIjeTY5LzuEMdrRxvZc/XkKengX6hZLbWC
	BmRWGTYnE06ui3ezLIoESYkm2M4dmIRcK7kaqCFI2pF5vIoYCrYPWDixhqaRiSt3
	DDUU3RoKTTeMabGSN+W0CdqL7+a2F+8U5ixBWSPyoJH9IU2EsNrfzeqR3R/oUGmg
	v4Nl7HYetzDQltc/OfdXSVAvH07CwUaD1hydSoLTnZVH5OjXFlVoCikTQsT/0Ub5
	7LD/VNuUp0i6IclAkSB8S5V3qhcRl6AvfqU9yQ/H96DxpaPO0M7jK8FP2YUZCMQ4
	3O5DeJDPTQO6RB2DUX69SMFIL1JtVTk62PoIgkpI9clYpQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1nb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 08:30:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so359781485a.0
        for <linux-remoteproc@vger.kernel.org>; Fri, 18 Dec 2026 00:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582610; x=1798187410; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HCz0GP0Rk8fWFDheB8m1Ng/4wnV1AepDnQd5YszUQPE=;
        b=hpm5sapuyCnqEC3daf3DDIG+Y9ypszFioiwubQgQinm23HqPH7lFJkg4XpIOkhHDMf
         uGoGL2VVuTCyeuI3HmxAAsCOk60wPCdUP+rChb0rOC23w+HbAMmfWQcAYevDoCwFhzHb
         LQFXl1Tl8xBrCcu6U22QAy09jU0sX20GcpPPNxdGsUslNEHQ3KsSuxbTPpTDA8sLQCf0
         KpV9JudzsrCbfb5gkbvQ524H1w1bn4AL8Y2jx/O6zym2A/P4ZiHyMfELcjsSbjsjJd23
         R6/x/hpfh8dGlyq2Mcu0kTxHIlsJsWpfzIoDa9NRjyi9MtMjlVaMaNCNhR3L8quSuzIh
         7gqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582610; x=1798187410;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCz0GP0Rk8fWFDheB8m1Ng/4wnV1AepDnQd5YszUQPE=;
        b=sCoGttT6HtTYCnuOZZohTyLjDlhA634VWuP4L6Jc5qI9j282hMUJXLth7Yc/wrkcMB
         DjitPGFzsIDjQCpc2h6GyqQe9pZecQBUKx6OnnpoPXEbc6r5u1W1+OGQRjXBjvHhauqC
         p4ZAK/P8VZJXMkeEP1VdJZ3rsmb9TwfJTh1JKgH0Kh7+S+fm9VGaZ8zUBhh4iM3RvnwZ
         CrLqBtTnP63SjTq4Jlh3a+62F23LoRTwCWXASiw8q+8vsJIRC/FZEE0/1AKW8VW+mC/V
         Jxeo9i0P/jcmNijDbiqm18UfXx2g1xmQEdDH9PW85qnaZ99LWmrCYmJdDcvkziS1z6Dv
         JEdg==
X-Forwarded-Encrypted: i=1; AL+hErFcJkDjw311sF/ses73D9iSvBHz8rBy1wcmmg3b1oOxtrhdbSlLBp94zg0EQQs9GdSfvPpd62iEUKiUcMjyNFo8@vger.kernel.org
X-Gm-Message-State: AB4q+uG4YtrJEwnAAueNJJcgNVs3CLRQcNzaVmWQ/b5SWP333lqNyAFS
	8x3l7Sf7Nhjf4mXHsP0ThldjW6isIsvzCNKUqmmZ5wr/HPwvc+iXnWvaugQVlBlaTZAadGdSE8X
	anuhC+0Jod8FBlNHs1/JKO/SO9zTrBFpdhPcOio2v/gPUfP87Y5xLfvJtxjRcWUziYKiiaU+B
X-Gm-Gg: AZFdTZfuELq52FpCFaT14KVBfMBSn2M0avNFStdO7Flh+LmHbYhaHKIeyNcTzw+JPgH
	zc1ZnQVdBn5qnHN6dX8LMxp9Rl4Qv7fGBq4/sJZUtQ6iKvzDRsrzJ7hbgNAA9Zy+c0moCq0zf+T
	Lf1gXB+qM5VZtAbUQQ7LXXWjhdo/18wAkb/N1wTT/YDNYnC+NHZOylRDK9HeaZSgwDYVDsegpem
	xj6oeHbTkpjUgEekaDYiNCy/CBctnxmayR19bNEIuBM1yRGuuS9of/zYgSI2NcyKDBrnvn3wR4E
	hUmIbKFg8UMgYvodPpu2xJL7tGimHRaU+UTiUGH5ZDbjyL6s0qD4GnvEmgt/cmaU2rVPEo8omgY
	6UdvY56gmolCk+HNNo5cnTFODiNSjLPqd6DvBCG8LTSHuuBfmAzotzdAuFKxeOeqqf2176mG9XE
	A=
X-Received: by 2002:a05:620a:2410:20b0:93e:84e5:3c66 with SMTP id af79cd13be357-94f126c8195mr603345885a.40.1797582609976;
        Fri, 18 Dec 2026 00:30:09 -0800 (PST)
X-Received: by 2002:a05:620a:2410:20b0:93e:84e5:3c66 with SMTP id af79cd13be357-94f126c8195mr603337485a.40.1797582609022;
        Fri, 18 Dec 2026 00:30:09 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fcfd3sm36136515e9.1.2026.12.18.00.30.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:30:08 -0800 (PST)
Date: Fri, 18 Dec 2026 10:30:06 +0200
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
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
Message-ID: <yrhmujsd4hoevrhqng2bbjscni3ya3j45euwf34j6kikebr2gs@4wlbjoqt3c7o>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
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
In-Reply-To: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ef13 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=DXypsMW7Ghs1V92OtA4A:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX541bGTID+GCK
 k2QHBDzplYAneYl9VUZBYBj07VsqplqQqzWA1mx7lZ53ru5IWSaKxUAqWb5pNI0Uebau49/SbDD
 WBwBQTQhdMF4ZaLFphySysM6zGuA3dw2mC33E9gewEbKiY68y3wo99YTMSZ4Ja4X3jZJ7NgHiqz
 zSXZ31dtmuKShZpDYBV2d/VRhWVUD2xAsZts+j84pK+UtMu7Dh2MOTMAHEyqBerCcvjQQ58NTm1
 LGt8JS58GcCIhZiq1j63fQQxs8xmgWXdKJGc8l7Vi0qbuffeFFVoajWV+pMGFajysobQi8ncadg
 GWRVYAUtbC5aHFZ48fqvYZWLfMVRXnHMhYrbZhfESVUBc0pKreMDzgQ3dx8SoyPldHnG0Rzzqfi
 fMwBn3yrHSIKEfiND220qK+1vxWm92BfLPLxqlQghDK9Ib9Mv+t9mnvqZdWPF3egII55LdwaZrS
 odkSW/4QILWKzCdMnag==
X-Proofpoint-ORIG-GUID: stqt5Yy82XCMyMl-yJwrLU2WzJaTCn3G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX6F6TaaohBr49
 heq3KEnv6J7DsSgeFh6T2emKfBnyVPAHkQj9q0LACMJRnhH1jBwr6KX8aPImG1NJ4WYw2dPgAHq
 E4YUOsXmK9vGjRVgT+r2B919ldM1lsw=
X-Proofpoint-GUID: stqt5Yy82XCMyMl-yJwrLU2WzJaTCn3G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-17 21:45:33, Dmitry Baryshkov wrote:
> Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> is relocatable and the Windows packages only ask for a 20 MiB region
> with 1 MiB alignment, so place it in the free space after the GPU
> region.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
