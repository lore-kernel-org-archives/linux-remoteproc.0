Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578708;
	b=aik8mPt+Ee4qLU4a8m/rHTUmb//upIehEUBw/9ATfD5Jr8QeraoaSTUP+qscxti/Rbzz
	 /GBVHv1E1Z8VNi4pkiVe7xyDNhTrnHmkjC3fKOffXk3bCJYOEpGEe4LDvIBJf+eIZmpuJ
	 ZmQSGXixs607qpcS+xwxX7mx6KLdH5SbJjyu3AjOWcKI/DW26hSo05PfNUPLPjPqU7STQ
	 G/E9ewqwF9vprawAfUoqJhe8Gpjw9iQ7Vcz98Rnq2DznF4A6cBdwk7S0qi63qvrzxWji4
	 +24z+lXqZQG6oQ/JJ9t4+juPvBuRgUzPV/zbJrV8deODC6oRGUZ/fwPErQ3iuL2/wNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578708;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/QCd4CX/qCWSiVC0azUIsDN8JgwRE3jofeRjxCV4Opw=;
	b=SfHOuuJBkjt9xUcupedz+i3uFA684zVW2YSrhZv53HIgjw65Bd4nGY1D9/K3mGYDiRgR
	 cBc0VvyOB4go5VT9qoNQnJ/5snhDqXnEkIJAhBzLZL/5ts3IuLJhX6/scrWWyEa0GWTbY
	 a1ysdLMNhPHapFH/VxzvPM8wSMfQh6IY/FmqVnLSOhUmWDVAAZ36X1mB6TNeyjzzn6f1R
	 oqIRHhDHhspV1/mWR1rxC3qOqbNHSbGzP8dRDW+iTeGPJhTT+NmxQ2aPSd456D3W60mgF
	 6NUNJm1UntfWOhSKLH1ta9VV+L97kTrP5n08jYvBX7FkfL6+0gWIkssBrI0YSUhLAyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGKTzdui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DB1606A32E;
	Fri, 18 Dec 2026 07:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGKTzdui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DDFD1F000D9;
	Fri, 18 Dec 2026 07:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578708;
	bh=/QCd4CX/qCWSiVC0azUIsDN8JgwRE3jofeRjxCV4Opw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eGKTzduiq+frkyqgPIU/exLObj3C3NKcvKe+AvAT4E7BhxSHlE6EZCKlHCeP8VO+k
	 LCjvl6zEmjaw+vAL1B/7kIsZGkZCkASy9AV7JC8K1O/QS3C9+HhSePbmd6Cdgr67B8
	 6eXmy9uRUokjT8PNFWmU3y1d6rnPiObxLyt9bogNkGBnClv6EoxxpB8OegStxNG2KS
	 Dp1M1QZppHesALiVTsg5rtbuEyaFXoKaH5YAgoMD5tmk7JNZ1cDTGBDYi4h0xABpEh
	 d/MvSFU0dOd8OfgDrAUbMYInpnrP3cZt9zBuYtaGQ5JoRHTSaHrNlVJjLqLYFT9e1j
	 DPoGcRB1R6fEw==
Date: Fri, 18 Dec 2026 08:25:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Devon Openheim <devopenm@proton.me>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: remoteproc: qcom,adsp: Add MSM8937
 ADSP compatible
Message-ID: <20261218-axiomatic-adamant-llama-1fd63e@quoll>
References: <20261212-msm8937-adsp-v2-0-ea68e838b441@proton.me>
 <20261212-msm8937-adsp-v2-1-ea68e838b441@proton.me>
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
In-Reply-To: <20261212-msm8937-adsp-v2-1-ea68e838b441@proton.me>

On Sat, Dec 12, 2026 at 08:05:59AM +0100, Devon Openheim wrote:
> Add qcom,msm8937-adsp-pil to the compatible enum and to the CX
> power-domains and qcom,qmp: false conditionals.
> 

Looks compatible with other variant, no?

Best regards,
Krzysztof

