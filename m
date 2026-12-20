Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793089;
	b=M8jSt41jQIesHHXQSwjrzC8npoxP++hzg996pHh/Mhovl1h3Q3TQysu3L32H1RWB/5pP
	 aRAyYnURVXk8v/rZ8aCBbd+46A7BKbUHPTvN1diwXUzmjYqBmjTfyoJX2PGHlIM4GIagz
	 Eh+9YWEFceHjW7nEdITTlNCrovXRLB+XhN9fMKkroxr8+/PYZwCcEGyLAdPzrFHm1vluQ
	 f6mKSC8YEwtYijdQEZRAi5S0uKAFMX7YBsPnteICsh2WYDrbYatPtuERWYl/d/Lesb+th
	 vcQkDTvf/Bq5ZK8gjKiFngoimkgmiU0jivLFFV+4Zy0vLVtvLeR1u1T84SpNrAgFdtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793089;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nsnG699tKXh7DszvMky0A0iNlIjNhr90vF5E6xMGBdI=;
	b=FH6zLp8G0sWHgCMUR6grFwHPYfI/NQWAx5V6g4UF9yqT1SG5UNuIp0lJuuyeKtScmTjz
	 Kx1SfhHdUrRys+6Pk3K+xwyPTOw39Ob+fH9EK03vamEESFI+ShO2qzP94hbFhdBP09Y7/
	 zX1puqQtSaL/jTzeFvZPO2mAhgPDGWvPQJungh3z4ldXqnLI7qit4HqIGkRJxrUJWDrPW
	 5Y7z+3wp4ZgW32CruDcDey+a4Vf6EkSH8N0v4lW4+Rv5MEUiJVNinBSiavS53RXuR/RKB
	 MPsjzAhcrB6Quukl5JFtDt9+Xy9JnHhhlPWUVs6N4TxjDwrSn7nOHozyHWL65RBfV7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEw4rfH0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF3E606A336;
	Sun, 20 Dec 2026 18:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEw4rfH0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CA541F000DD;
	Sun, 20 Dec 2026 18:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793089;
	bh=nsnG699tKXh7DszvMky0A0iNlIjNhr90vF5E6xMGBdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OEw4rfH0TR+fH+V+u7LNhrzCKwScMCtJMbrSTHr+sFN2fTSEO32DpFciz4R46CUjG
	 1hHcjV/LAdQQwKxkk7TIihJ5GwoZAhFecfulZnV6t3e8ZVzRexo5Pv4HMoAD4ab4n0
	 U8qpC1s19L+MyrXqkow1S6ni2/6qJ6Om0l83thlmdwLhQskogvZyQ5z+R59MgdC3Bc
	 rYBECEkU9FAr1bWlQfTAqNWRlG7ZmXdE22DBy5qZ7aXKSTfeLLDqQEdGseqGzkRJZg
	 CF6S0gLHEnWWviPuw2Akfn6TFuYjhT9AOEZq15wh3SwVgigO/OwhTacAcMXuSars+h
	 89B8dl/rwBHOw==
Date: Sun, 20 Dec 2026 19:58:06 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Devon Openheim <devopenm@proton.me>
Cc: Rob Herring <robh@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>, linux-remoteproc@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: msm8937: Add ADSP remoteproc
 and APR nodes
Message-ID: <20261220-indefinable-fennec-of-order-fb6c6b@quoll>
References: <20261218-msm8937-adsp-v3-0-624d4f97261d@proton.me>
 <20261218-msm8937-adsp-v3-2-624d4f97261d@proton.me>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-msm8937-adsp-v3-2-624d4f97261d@proton.me>


On Fri, 18 Dec 2026 09:16:28 +0100, Devon Openheim wrote:
> Add the ADSP/LPASS remoteproc node with its SMD edge and APR
> services to msm8937.dtsi.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  arch/arm64/boot/dts/qcom/msm8937.dtsi | 113 ++++++++++++++++++++++++++++++++++
>  1 file changed, 113 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




