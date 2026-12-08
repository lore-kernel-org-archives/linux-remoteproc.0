Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744947;
	b=KMxMbHOTg6MIzKafz1C2P8DerFRQtSR7dCCFit3hEFe75DIHvyI07kGV3VY3c7bnJJLO
	 DHP+PRd4yMeIkD1FlPpFT0aeO3ELIeW6j42GUw0sJ9Vb5qggncnNixGXOBoVRnSAZV6Di
	 21NOyuexrHv28Ps5F4lWj8+MoO8hNd8uGZOtjVFnAmx7vOPuUoXLaERQMV1Adj1wQurni
	 nnzwBTGieB9Je3drtAONBqrOKFm0iKLoMnGRwLix2eVKQIMs/7fenPiGy16VBpBdoMEGf
	 ZfDDf4GKR//mX0KM3kxToNlYkEu7mJhywrsYDYGDTdCipjPuISzcKyXbg7/OcpWrhBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744947;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CUVPzlx8ANeGahr8r5uk4IIVhlhD35ZTpOkk0+k3bn8=;
	b=dlb/2V+foPNiLESlpzpef5X0bT5Nt0m+jKs2X2eJ9RDythynGSyrS0+S73YDemi9y7pN
	 QyKWEOg4ITqem9plZW7TfuIUgbaWwHU0GXvIHFE0pg6V0nJBSO8pyTYNn5P74jhvNnxqV
	 ewmpnTRDFcVZEd9t9wvLrUttsbOIayBkWCHM+G/PsZr+MeRjH1B7az0ktbCWGK+bEQxFi
	 4Cqrh0cpS750kfv6Cv468QsM+Nixp/PhD0Zfnku3kV/R29qvszoSEMPbQU9bNWoFSHedM
	 zWU+EOdDzELJiSw6+1SaV2k7WNnUa8JDZwGhojdgO5shaMbdA/4osT7+fCsSYxRdJ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksiat8Z3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC4F606A31D;
	Tue,  8 Dec 2026 15:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksiat8Z3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EEF71F0092B;
	Tue,  8 Dec 2026 15:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744946;
	bh=CUVPzlx8ANeGahr8r5uk4IIVhlhD35ZTpOkk0+k3bn8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ksiat8Z3ChZRaTop93ZLjKBIpd+OEhmYhGks4MkTIwL6HH3l7SbAx/KpCJRYe8vMg
	 Bq0NuM3IBjezKeraZG5EQyuRBhzF7Abbeyon7/VxWrNT/X/jnFmwBF96DzJMOT5G6m
	 Jh+eGnabk+dk/5aoR+CtldFaL+pE0LFeQkzEA1lAq3GVukZA2vyXUKO77dEl9d80kn
	 fFkIaiGNrWMjVPRkVEsWe8xqFI8HTfMiUlwMObmk40XjpBFPz5rOnmVh0pEZQ8Sbof
	 I4XEzN82OggkQs/ttBXVEPOdl9hQK57FxmNaYtd6kb0za1h7umlKT/g86GPUNRjTEg
	 7sQvYBRjgGhiQ==
Date: Tue, 8 Dec 2026 09:49:05 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Mathieu Poirier <mathieu.poirier@linaro.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
	devicetree@vger.kernel.org,
	Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v2 1/8] dt-bindings: remoteproc: qcom,nord-pas: Add
 ADSP1/2 compatibles
Message-ID: <179674494463.407747.11395939042170519685.robh@kernel.org>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
 <20261201070137.360878-2-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261201070137.360878-2-shengchao.guo@oss.qualcomm.com>


On Tue, 01 Dec 2026 15:01:30 +0800, Shawn Guo wrote:
> Nord's HPASS audio subsystem has three QDSP6 instances, ADSP0/1/2, each
> with its own independent QDSP6SS block and its own Peripheral
> Authentication Service image. Add the compatible strings for the two
> that are not yet described.
> 
> The instances are not interchangeable: the shared HPASS resources
> (CRM_COMMON clock/reset and the AG_NOC bridge) are owned by ADSP0, which
> initializes them before ADSP1/ADSP2 can boot. That asymmetry is inherent
> to each instance rather than to the board, so it is expressed by the
> compatible alone and needs no additional property.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/remoteproc/qcom,nord-pas.yaml         | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

